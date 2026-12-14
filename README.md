# OpenQASM Quantum Computing Examples

A clean, portable collection of standard **OpenQASM 2.0** circuits and optimization inputs organized by algorithm family. Every `.qasm` file is written in standard OpenQASM 2.0 so you can run it on **Ojanvu Planck 2** (`https://cloud.ojanvu.com`), Qiskit, Cirq, Amazon Braket, or any OpenQASM-compatible quantum backend or simulator.

## Repository Structure

| Folder | Focus | Circuits / Files |
| :--- | :--- | :---: |
| [`01-fundamentals/`](01-fundamentals/) | Superposition, Bloch sphere rotations, Born rule, phase kickback | 5 `.qasm` |
| [`02-entanglement-and-nonlocality/`](02-entanglement-and-nonlocality/) | Bell states, GHZ states (3Q, 8Q), CHSH Bell basis test | 5 `.qasm` |
| [`03-quantum-algorithms/`](03-quantum-algorithms/) | Deutsch, Deutsch-Jozsa, Bernstein-Vazirani, Grover, 3Q QFT, Teleportation | 6 `.qasm` |
| [`04-variational-and-qaoa/`](04-variational-and-qaoa/) | Gate-based QAOA Max-Cut (K3, C4), Ising chain, variational classifier | 4 `.qasm` |
| [`05-quantum-chemistry-vqe/`](05-quantum-chemistry-vqe/) | 2-qubit H2 VQE (ZZ and XX bases), double-CX ansatz, LiH trial state | 4 `.qasm` |
| [`06-quantum-error-correction/`](06-quantum-error-correction/) | 3-qubit and 5-qubit repetition codes, [[4,2,2]] error-detecting code | 3 `.qasm` |
| [`07-hardware-benchmarks/`](07-hardware-benchmarks/) | Mirror circuits (4Q, 16Q) and log-depth GHZ scalability (64Q, 336Q) | 4 `.qasm` |
| [`08-optimization-and-solvers/`](08-optimization-and-solvers/) | QUBO, Sparse BQM (up to 1M vars), and Coherent Linear Solver (Ax = b) | 3 `.json` |

## Quick Start on Ojanvu Quantum Cloud

1. Create a free account at [https://cloud.ojanvu.com](https://cloud.ojanvu.com).
2. Open the **Compiler** tab, click **Import**, and select any `.qasm` file from the folders above.
3. Click **Run on Hardware** to execute on Ojanvu Planck 2 and inspect the measurement histogram, counts, and PDF report.

You can also run any circuit programmatically with the official Python or Node.js SDK:

```bash
pip install ojanvu
```

```python
from pathlib import Path
from ojanvu import OjanvuClient

client = OjanvuClient(api_key="YOUR_API_KEY")
qasm = Path("02-entanglement-and-nonlocality/bell_phi_plus.qasm").read_text()
result = client.run(qasm, shots=1000, name="Bell-Phi-Plus").result()
print("Counts:", result.counts)
```

## Notes on Bit Ordering

OpenQASM uses little-endian bitstring ordering: the rightmost bit corresponds to `q[0]`, and the leftmost bit corresponds to `q[n-1]`. For example, in a 3-qubit circuit, bitstring `100` means `q[2] = 1, q[1] = 0, q[0] = 0`.

## License

Apache 2.0. Free to use, modify, and share for research, teaching, and hardware testing.
