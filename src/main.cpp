#include <mpi.h>
#include <immintrin.h>

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstring>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

struct Matrix {
    int n = 0;
    int stride = 0;
    std::vector<double> data;

    Matrix() = default;
    explicit Matrix(int n_) { reset(n_); }

    void reset(int n_) {
        n = n_;
        stride = ((n + 3) / 4) * 4;
        data.assign((size_t)n * stride, 0.0);
    }

    inline double* row(int i) { return data.data() + (size_t)i * stride; }
    inline const double* row(int i) const { return data.data() + (size_t)i * stride; }
    inline double& at(int i, int j) { return data[(size_t)i * stride + j]; }
    inline const double& at(int i, int j) const { return data[(size_t)i * stride + j]; }
};

static std::vector<int> parse_list(const std::string& s) {
    std::vector<int> values;
    std::stringstream ss(s);
    std::string item;
    while (std::getline(ss, item, ',')) {
        if (!item.empty()) values.push_back(std::stoi(item));
    }
    return values;
}

static double rand01(unsigned int& seed) {
    seed = seed * 1103515245u + 12345u;
    return (double)((seed / 65536u) % 32768u) / 32768.0;
}

static Matrix generate_matrix(int n, unsigned int seed) {
    Matrix A(n);

    // 先构造上三角矩阵 U，保证对角元远离 0
    for (int i = 0; i < n; ++i) {
        for (int j = i; j < n; ++j) {
            double x = rand01(seed) * 2.0 - 1.0;
            if (i == j) x = 8.0 + rand01(seed) * 2.0;
            A.at(i, j) = x;
        }
    }

    // 使用低编号行到高编号行的随机倍加，构造 A = L U。
    // 这种变换不会破坏不选主元高斯消去的非零主元结构。
    int transforms = std::max(4 * n, 1);
    for (int t = 0; t < transforms; ++t) {
        int src = (int)(rand01(seed) * n);
        int dst = (int)(rand01(seed) * n);
        if (src >= dst) std::swap(src, dst);
        if (src == dst) continue;
        double mul = (rand01(seed) * 2.0 - 1.0) * 0.25;
        for (int j = src; j < n; ++j) {
            A.at(dst, j) += mul * A.at(src, j);
        }
    }
    return A;
}

static void normalize_scalar(Matrix& A, int k) {
    double pivot = A.at(k, k);
    for (int j = k + 1; j < A.n; ++j) A.at(k, j) /= pivot;
    A.at(k, k) = 1.0;
}

static void update_scalar(Matrix& A, int k, int i) {
    double factor = A.at(i, k);
    for (int j = k + 1; j < A.n; ++j) {
        A.at(i, j) -= factor * A.at(k, j);
    }
    A.at(i, k) = 0.0;
}

static void normalize_avx(Matrix& A, int k) {
#if defined(__AVX__)
    double pivot = A.at(k, k);
    __m256d vpivot = _mm256_set1_pd(pivot);
    int j = k + 1;
    for (; j <= A.n - 4; j += 4) {
        __m256d row = _mm256_loadu_pd(&A.at(k, j));
        row = _mm256_div_pd(row, vpivot);
        _mm256_storeu_pd(&A.at(k, j), row);
    }
    for (; j < A.n; ++j) A.at(k, j) /= pivot;
    A.at(k, k) = 1.0;
#else
    normalize_scalar(A, k);
#endif
}

static void update_avx(Matrix& A, int k, int i) {
#if defined(__AVX__)
    double factor = A.at(i, k);
    __m256d vfactor = _mm256_set1_pd(factor);
    int j = k + 1;
    for (; j <= A.n - 4; j += 4) {
        __m256d target = _mm256_loadu_pd(&A.at(i, j));
        __m256d pivot_row = _mm256_loadu_pd(&A.at(k, j));
#if defined(__FMA__)
        __m256d result = _mm256_fnmadd_pd(vfactor, pivot_row, target);
#else
        __m256d result = _mm256_sub_pd(target, _mm256_mul_pd(vfactor, pivot_row));
#endif
        _mm256_storeu_pd(&A.at(i, j), result);
    }
    for (; j < A.n; ++j) A.at(i, j) -= factor * A.at(k, j);
    A.at(i, k) = 0.0;
#else
    update_scalar(A, k, i);
#endif
}

static double serial_elim(Matrix& A, bool use_avx) {
    auto t0 = std::chrono::high_resolution_clock::now();
    for (int k = 0; k < A.n; ++k) {
        if (use_avx) normalize_avx(A, k);
        else normalize_scalar(A, k);
        for (int i = k + 1; i < A.n; ++i) {
            if (use_avx) update_avx(A, k, i);
            else update_scalar(A, k, i);
        }
    }
    auto t1 = std::chrono::high_resolution_clock::now();
    return std::chrono::duration<double, std::milli>(t1 - t0).count();
}

static int block_owner(int row, int n, int size) {
    int block = (n + size - 1) / size;
    int owner = row / block;
    if (owner >= size) owner = size - 1;
    return owner;
}

static int owner_of(int row, int n, int size, int mode) {
    // mode = 0: cyclic, mode = 1: block
    if (mode == 0) return row % size;
    return block_owner(row, n, size);
}

static double mpi_elim(Matrix& A, int mode, bool use_avx, MPI_Comm comm) {
    int rank, size;
    MPI_Comm_rank(comm, &rank);
    MPI_Comm_size(comm, &size);

    MPI_Barrier(comm);
    double t0 = MPI_Wtime();

    for (int k = 0; k < A.n; ++k) {
        int owner = owner_of(k, A.n, size, mode);
        if (rank == owner) {
            if (use_avx) normalize_avx(A, k);
            else normalize_scalar(A, k);
        }

        // 广播第 k 行主元右侧区域。其他进程只需要读取主元行进行本轮消去。
        MPI_Bcast(&A.at(k, k), A.n - k, MPI_DOUBLE, owner, comm);

        for (int i = k + 1; i < A.n; ++i) {
            if (owner_of(i, A.n, size, mode) == rank) {
                if (use_avx) update_avx(A, k, i);
                else update_scalar(A, k, i);
            }
        }
    }

    // 将最终每一行从所属进程广播出来，使 rank 0 得到完整结果矩阵。
    for (int i = 0; i < A.n; ++i) {
        int owner = owner_of(i, A.n, size, mode);
        MPI_Bcast(A.row(i), A.stride, MPI_DOUBLE, owner, comm);
    }

    MPI_Barrier(comm);
    double t1 = MPI_Wtime();
    return (t1 - t0) * 1000.0;
}

static double max_abs_diff(const Matrix& A, const Matrix& B) {
    double ans = 0.0;
    for (int i = 0; i < A.n; ++i) {
        for (int j = 0; j < A.n; ++j) {
            ans = std::max(ans, std::fabs(A.at(i, j) - B.at(i, j)));
        }
    }
    return ans;
}

static bool file_exists(const std::string& path) {
    std::ifstream f(path);
    return f.good();
}

struct Options {
    std::vector<int> sizes = {256, 512, 1024};
    int reps = 3;
    std::string csv = "results.csv";
    bool append = false;
};

static Options parse_args(int argc, char** argv) {
    Options opt;
    for (int i = 1; i < argc; ++i) {
        std::string a = argv[i];
        if (a == "--sizes" && i + 1 < argc) opt.sizes = parse_list(argv[++i]);
        else if (a == "--reps" && i + 1 < argc) opt.reps = std::stoi(argv[++i]);
        else if (a == "--csv" && i + 1 < argc) opt.csv = argv[++i];
        else if (a == "--append") opt.append = true;
    }
    return opt;
}

static void write_line(std::ofstream& out, int n, int procs, const std::string& version,
                       double t, double speedup, double diff) {
    out << n << ',' << procs << ',' << version << ','
        << std::fixed << std::setprecision(6) << t << ','
        << std::fixed << std::setprecision(6) << speedup << ','
        << std::scientific << std::setprecision(6) << diff << '\n';
}

int main(int argc, char** argv) {
    MPI_Init(&argc, &argv);
    int rank, procs;
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &procs);

    Options opt = parse_args(argc, argv);

    std::ofstream csv;
    if (rank == 0) {
        bool need_header = !opt.append || !file_exists(opt.csv);
        csv.open(opt.csv, opt.append ? std::ios::app : std::ios::out);
        if (need_header) csv << "n,procs,version,time_ms,speedup,max_abs_diff\n";
    }

    for (int n : opt.sizes) {
        if (rank == 0) {
            std::cout << "\nN = " << n << ", MPI processes = " << procs << "\n";
            std::cout << std::left << std::setw(18) << "version"
                      << std::right << std::setw(14) << "time(ms)"
                      << std::setw(14) << "speedup"
                      << std::setw(18) << "max_abs_diff" << "\n";
        }

        Matrix base = generate_matrix(n, 1234u + (unsigned)n);
        Matrix serial_ref = base;
        double serial_time = 0.0;
        if (rank == 0) {
            std::vector<double> times;
            for (int r = 0; r < opt.reps; ++r) {
                Matrix tmp = base;
                times.push_back(serial_elim(tmp, false));
                if (r == 0) serial_ref = tmp;
            }
            std::sort(times.begin(), times.end());
            serial_time = times[times.size() / 2];
            write_line(csv, n, procs, "serial", serial_time, 1.0, 0.0);
            std::cout << std::left << std::setw(18) << "serial"
                      << std::right << std::setw(14) << std::fixed << std::setprecision(4) << serial_time
                      << std::setw(14) << "1.0000"
                      << std::setw(18) << "0.00e+00" << "\n";

            times.clear();
            Matrix avx_ref;
            for (int r = 0; r < opt.reps; ++r) {
                Matrix tmp = base;
                times.push_back(serial_elim(tmp, true));
                if (r == 0) avx_ref = tmp;
            }
            std::sort(times.begin(), times.end());
            double t = times[times.size() / 2];
            double diff = max_abs_diff(serial_ref, avx_ref);
            write_line(csv, n, procs, "serial_avx", t, serial_time / t, diff);
            std::cout << std::left << std::setw(18) << "serial_avx"
                      << std::right << std::setw(14) << std::fixed << std::setprecision(4) << t
                      << std::setw(14) << std::fixed << std::setprecision(4) << serial_time / t
                      << std::setw(18) << std::scientific << std::setprecision(2) << diff << "\n";
        }

        // 广播串行参考矩阵，用于 rank 0 计算误差。
        MPI_Bcast(&serial_time, 1, MPI_DOUBLE, 0, MPI_COMM_WORLD);
        MPI_Bcast(serial_ref.data.data(), (int)serial_ref.data.size(), MPI_DOUBLE, 0, MPI_COMM_WORLD);

        struct CaseDef { const char* name; int mode; bool avx; } cases[] = {
            {"mpi_cyclic", 0, false},
            {"mpi_block", 1, false},
            {"mpi_cyclic_avx", 0, true}
        };

        for (const auto& c : cases) {
            std::vector<double> times;
            Matrix result;
            for (int r = 0; r < opt.reps; ++r) {
                Matrix A = base;
                double t = mpi_elim(A, c.mode, c.avx, MPI_COMM_WORLD);
                times.push_back(t);
                if (r == 0) result = std::move(A);
            }
            std::sort(times.begin(), times.end());
            double t = times[times.size() / 2];
            if (rank == 0) {
                double diff = max_abs_diff(serial_ref, result);
                write_line(csv, n, procs, c.name, t, serial_time / t, diff);
                std::cout << std::left << std::setw(18) << c.name
                          << std::right << std::setw(14) << std::fixed << std::setprecision(4) << t
                          << std::setw(14) << std::fixed << std::setprecision(4) << serial_time / t
                          << std::setw(18) << std::scientific << std::setprecision(2) << diff << "\n";
            }
        }
    }

    if (rank == 0) csv.close();
    MPI_Finalize();
    return 0;
}
