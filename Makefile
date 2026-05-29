CXX=mpicxx
CXXFLAGS=-std=c++17 -O3 -march=native
TARGET=gauss_mpi
SRC=src/main.cpp

all:
	$(CXX) $(CXXFLAGS) $(SRC) -o $(TARGET)

asm:
	$(CXX) $(CXXFLAGS) -S $(SRC) -o gauss_mpi.s

run:
	rm -f results.csv
	for p in 1 2 4 8; do mpirun -np $$p ./$(TARGET) --sizes 256,512,1024 --reps 3 --csv results.csv --append; done

clean:
	rm -f $(TARGET) $(TARGET).exe results.csv gauss_mpi.s
