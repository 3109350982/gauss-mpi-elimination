# 普通高斯消去 MPI 并行化实验

姓名：林科融  
学号：2413121

## 版本说明

本项目实现普通高斯消去的基础 MPI 并行化：

- `serial`：串行基准版本
- `serial_avx`：串行 + AVX 内层向量化
- `mpi_cyclic`：MPI 循环行划分
- `mpi_block`：MPI 连续块行划分
- `mpi_cyclic_avx`：MPI 循环行划分 + AVX

## Windows / MSYS2 UCRT64 + Microsoft MPI 方式

推荐在 MSYS2 UCRT64 终端中安装 GCC 与 MS-MPI 开发包：

```bash
pacman -S mingw-w64-ucrt-x86_64-gcc mingw-w64-ucrt-x86_64-msmpi python mingw-w64-ucrt-x86_64-make
```

如果系统没有 `mpiexec`，还需要安装 Microsoft MPI Runtime，并把 Microsoft MPI 的 `Bin` 目录加入 PATH。

常见编译命令如下：

```bash
g++ -std=c++17 -O3 -march=native src/main.cpp -o gauss_mpi.exe -lmsmpi
```

运行示例：

```bash
rm -f results.csv
mpiexec -n 1 ./gauss_mpi.exe --sizes 256,512,1024 --reps 3 --csv results.csv --append
mpiexec -n 2 ./gauss_mpi.exe --sizes 256,512,1024 --reps 3 --csv results.csv --append
mpiexec -n 4 ./gauss_mpi.exe --sizes 256,512,1024 --reps 3 --csv results.csv --append
mpiexec -n 8 ./gauss_mpi.exe --sizes 256,512,1024 --reps 3 --csv results.csv --append
```

## Linux / WSL 方式

如果使用 WSL Ubuntu，可安装 MPICH：

```bash
sudo apt update
sudo apt install mpich g++ python3
mpicxx -std=c++17 -O3 -march=native src/main.cpp -o gauss_mpi
```

运行：

```bash
rm -f results.csv
for p in 1 2 4 8; do
  mpirun -np $p ./gauss_mpi --sizes 256,512,1024 --reps 3 --csv results.csv --append
done
```

## 生成表格和图

```bash
python scripts/csv_to_latex.py results.csv results_table.tex
python scripts/plot_results.py results.csv images
```

生成汇编代码：

```bash
mpicxx -std=c++17 -O3 -march=native -S src/main.cpp -o gauss_mpi.s
```

跑完后将 `results.csv` 和 `gauss_mpi.s` 发给我，可以继续生成最终报告。
