import csv
import os
import sys
from collections import defaultdict
import matplotlib.pyplot as plt

if len(sys.argv) < 3:
    print('usage: python scripts/plot_results.py results.csv images')
    sys.exit(1)

inp, outdir = sys.argv[1], sys.argv[2]
os.makedirs(outdir, exist_ok=True)
rows = []
with open(inp, newline='', encoding='utf-8') as f:
    for r in csv.DictReader(f):
        r['n'] = int(r['n']); r['procs'] = int(r['procs'])
        r['time_ms'] = float(r['time_ms']); r['speedup'] = float(r['speedup'])
        rows.append(r)

versions = ['mpi_cyclic', 'mpi_block', 'mpi_cyclic_avx']
for n in sorted({r['n'] for r in rows}):
    plt.figure(figsize=(7,4.5))
    for v in versions:
        xs = sorted({r['procs'] for r in rows if r['n']==n and r['version']==v})
        ys = [next(r['speedup'] for r in rows if r['n']==n and r['version']==v and r['procs']==p) for p in xs]
        plt.plot(xs, ys, marker='o', label=v)
    plt.axhline(1.0, linestyle='--', linewidth=1, label='serial')
    plt.xlabel('MPI processes')
    plt.ylabel('Speedup vs serial')
    plt.title(f'Speedup under different process counts (n={n})')
    plt.grid(True, alpha=0.3)
    plt.legend()
    plt.tight_layout()
    plt.savefig(os.path.join(outdir, f'speedup_n{n}.png'), dpi=150)
    plt.close()

# 最大规模运行时间图
nmax = max(r['n'] for r in rows)
plt.figure(figsize=(7,4.5))
for v in versions:
    xs = sorted({r['procs'] for r in rows if r['n']==nmax and r['version']==v})
    ys = [next(r['time_ms'] for r in rows if r['n']==nmax and r['version']==v and r['procs']==p) for p in xs]
    plt.plot(xs, ys, marker='o', label=v)
serial_time = next(r['time_ms'] for r in rows if r['n']==nmax and r['version']=='serial')
plt.axhline(serial_time, linestyle='--', linewidth=1, label='serial')
plt.xlabel('MPI processes')
plt.ylabel('Time (ms)')
plt.title(f'Runtime under different process counts (n={nmax})')
plt.grid(True, alpha=0.3)
plt.legend()
plt.tight_layout()
plt.savefig(os.path.join(outdir, 'process_time.png'), dpi=150)
plt.close()

# 不同规模最佳时间图
best = {}
for r in rows:
    if r['version'] not in ['serial','serial_avx','mpi_cyclic','mpi_block','mpi_cyclic_avx']:
        continue
    k=(r['n'], r['version'])
    if k not in best or r['time_ms'] < best[k]: best[k] = r['time_ms']
plt.figure(figsize=(7,4.5))
for v in ['serial','serial_avx','mpi_cyclic','mpi_block','mpi_cyclic_avx']:
    xs = sorted({n for n, ver in best if ver==v})
    ys = [best[(n,v)] for n in xs]
    if xs: plt.plot(xs, ys, marker='o', label=v)
plt.xlabel('Matrix size n')
plt.ylabel('Best time (ms)')
plt.title('Best runtime under different matrix sizes')
plt.grid(True, alpha=0.3)
plt.legend()
plt.tight_layout()
plt.savefig(os.path.join(outdir, 'time_curve.png'), dpi=150)
plt.close()

print('figures written to', outdir)
