import csv
import sys
from collections import defaultdict

if len(sys.argv) < 3:
    print('usage: python scripts/csv_to_latex.py results.csv results_table.tex')
    sys.exit(1)

inp, outp = sys.argv[1], sys.argv[2]
rows = []
with open(inp, newline='', encoding='utf-8') as f:
    for r in csv.DictReader(f):
        rows.append(r)

with open(outp, 'w', encoding='utf-8') as out:
    out.write('\\begin{table}[H]\n\\centering\n\\small\n')
    out.write('\\caption{不同规模、进程数和 MPI 算法版本的运行结果}\n')
    out.write('\\begin{tabular}{rrrrrr}\n\\toprule\n')
    out.write('$n$ & 进程数 & 版本 & 运行时间/ms & 加速比 & 最大绝对误差 \\\\\n\\midrule\n')
    for r in rows:
        out.write(f"{r['n']} & {r['procs']} & \\texttt{{{r['version']}}} & {float(r['time_ms']):.4f} & {float(r['speedup']):.4f} & {float(r['max_abs_diff']):.2e} \\\\\n")
    out.write('\\bottomrule\n\\end{tabular}\n\\end{table}\n')

# 最优时间表
best = defaultdict(dict)
for r in rows:
    key = (r['n'], r['version'])
    t = float(r['time_ms'])
    if key not in best or t < best[key]['time']:
        best[key] = {'time': t, 'procs': r['procs'], 'speedup': float(r['speedup'])}

best_path = outp.replace('results_table', 'best_table')
with open(best_path, 'w', encoding='utf-8') as out:
    out.write('\\begin{table}[H]\n\\centering\n\\small\n')
    out.write('\\caption{各规模下不同版本的最短运行时间汇总}\n')
    out.write('\\begin{tabular}{rrrrr}\n\\toprule\n')
    out.write('$n$ & 最优进程数 & 版本 & 最短时间/ms & 相对 serial 加速比 \\\\\n\\midrule\n')
    for (n, version), v in sorted(best.items(), key=lambda x: (int(x[0][0]), x[0][1])):
        out.write(f"{n} & {v['procs']} & \\texttt{{{version}}} & {v['time']:.4f} & {v['speedup']:.4f} \\\\\n")
    out.write('\\bottomrule\n\\end{tabular}\n\\end{table}\n')

print('written:', outp, 'and', best_path)
