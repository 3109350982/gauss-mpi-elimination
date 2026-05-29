if (Test-Path results.csv) { Remove-Item results.csv }
$exe = ".\gauss_mpi.exe"
foreach ($p in 1,2,4,8) {
    mpiexec -n $p $exe --sizes 256,512,1024 --reps 3 --csv results.csv --append
}
python .\scripts\csv_to_latex.py results.csv results_table.tex
python .\scripts\plot_results.py results.csv images
