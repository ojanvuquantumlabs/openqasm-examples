// 6-qubit Bernstein-Vazirani algorithm (5 data qubits + 1 ancilla)
// Hidden bitstring s = 10110 (q[4..0])
OPENQASM 2.0;
include "qelib1.inc";

qreg q[6];
creg c[6];

x q[5];
h q[0];
h q[1];
h q[2];
h q[3];
h q[4];
h q[5];

// Oracle for s = 10110 (bits 1, 2, 4 set)
cx q[1], q[5];
cx q[2], q[5];
cx q[4], q[5];

h q[0];
h q[1];
h q[2];
h q[3];
h q[4];

measure q -> c;
