# 07 - Hardware Benchmarks

Mirror compute-uncompute benchmarks and wide log-depth GHZ circuits for testing qubit register capacity, circuit depth efficiency, and multi-qubit parity survival.

## How to Run on Ojanvu Quantum Cloud

1. **In the Web Portal (`https://cloud.ojanvu.com`):**
   - Open **Compiler**, click **Import**, and upload any `.qasm` file from this folder (or paste the code directly into the editor).
   - Click **Run on Hardware**, choose your shot count (recommended: `1000` shots), and submit.

2. **Via the Python SDK (`pip install ojanvu`):**
```python
from pathlib import Path
from ojanvu import OjanvuClient

client = OjanvuClient(api_key="YOUR_API_KEY")
qasm = Path("mirror_circuit_4q.qasm").read_text()
res = client.run(qasm, shots=1000).result()
print(res.counts)
```

## Expected Results

| Circuit | Qubits | Expected Measurement Distribution |
| :--- | :---: | :--- |
| `mirror_circuit_4q.qasm` | 4 | `0000` at ~100% return probability |
| `mirror_circuit_16q.qasm` | 16 | All-zeros `0000000000000000` at high return probability |
| `ghz_64q_logdepth.qasm` | 64 | ~50% all-zeros, ~50% all-ones (circuit depth 7) |
| `ghz_336q_logdepth.qasm` | 336 | ~50% all-zeros, ~50% all-ones across full 336-qubit register (optimal depth 10) |

## Circuit Descriptions

- **`mirror_circuit_4q.qasm`**: Applies a 4-qubit entangling layer followed immediately by its exact inverse; ideal execution returns deterministically to `|0000>`.
- **`mirror_circuit_16q.qasm`**: Scales the compute-uncompute mirror benchmark to 16 qubits to measure multi-qubit survival fidelity.
- **`ghz_64q_logdepth.qasm`**: Prepares a 64-qubit GHZ state in logarithmic depth (`depth = 7`) using a binary tree of parallel `cx` gates.
- **`ghz_336q_logdepth.qasm`**: Full-width 336-qubit GHZ circuit prepared in optimal depth `10` (`1` Hadamard + `9` parallel `cx` tree layers), suitable for testing wide register readout and Ojanvu's 336-qubit challenge.
