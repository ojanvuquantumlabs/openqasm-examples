# 04 - Variational Circuits and QAOA

Gate-based Quantum Approximate Optimization Algorithm (QAOA) circuits for Max-Cut, an Ising chain ansatz, and a parameterized variational quantum classifier.

## How to Run on Ojanvu Quantum Cloud

1. **In the Web Portal (`https://cloud.ojanvu.com`):**
   - Open **Compiler**, click **Import**, and upload any `.qasm` file from this folder (or paste the code directly into the editor).
   - Click **Run on Hardware**, choose your shot count (recommended: `1000` shots), and submit.

2. **Via the Python SDK (`pip install ojanvu`):**
```python
from pathlib import Path
from ojanvu import OjanvuClient

client = OjanvuClient(api_key="YOUR_API_KEY")
qasm = Path("qaoa_maxcut_ring_c4.qasm").read_text()
res = client.run(qasm, shots=1000).result()
print(res.counts)
```

## Expected Results

| Circuit | Qubits | Expected Measurement Distribution |
| :--- | :---: | :--- |
| `qaoa_maxcut_triangle_k3.qasm` | 3 | Concentrates probability on the 6 optimal Max-Cut states (cut = 2) |
| `qaoa_maxcut_ring_c4.qasm` | 4 | Peaks strongly on optimal cuts `0101` (~26.6%) and `1010` (~26.6%); expected cut = `3.0 / 4.0` (75%) |
| `qaoa_ising_chain_4q.qasm` | 4 | Peaks on anti-ferromagnetic alternating states (`0101`, `1010`) |
| `variational_classifier_3q.qasm` | 3 | Non-uniform 3-qubit output distribution reflecting feature encoding and trainable angles |

## Circuit Descriptions

- **`qaoa_maxcut_triangle_k3.qasm`**: Single-layer (`p = 1`) QAOA for Max-Cut on a 3-node triangle graph (`K3`) using standard `cx; rz; cx` cost layers and `rx` mixers.
- **`qaoa_maxcut_ring_c4.qasm`**: Single-layer (`p = 1`) QAOA for Max-Cut on a 4-node cycle graph (`C4`) at optimal analytical angles `gamma = pi/4` and `beta = pi/8`.
- **`qaoa_ising_chain_4q.qasm`**: 4-qubit nearest-neighbor Ising chain using native `rzz` interaction gates followed by global `rx` mixing rotations.
- **`variational_classifier_3q.qasm`**: 3-qubit hardware-efficient ansatz combining `ry` feature encoding, a `cx` entangling chain, and trainable single-qubit rotations for quantum machine learning workflows.
