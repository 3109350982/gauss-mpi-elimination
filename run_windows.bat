@echo off
if exist results.csv del results.csv
for %%p in (1 2 4 8) do (
  mpiexec -n %%p gauss_mpi.exe --sizes 256,512,1024 --reps 3 --csv results.csv --append
)
python scripts\csv_to_latex.py results.csv results_table.tex
python scripts\plot_results.py results.csv images
