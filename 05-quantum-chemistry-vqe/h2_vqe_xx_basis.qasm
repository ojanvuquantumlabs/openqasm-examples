// 2-qubit H2 molecule VQE ground-state ansatz (R = 0.7414 A, STO-3G parity mapping)
// Measurement in rotated (XX) basis for <X0 X1>
OPENQASM 2.0;
include "qelib1.inc";

qreg q[2];
creg c[2];

x q[0];
ry(-0.2235) q[1];
cx q[1], q[0];

// Basis rotation to X x X
h q[0];
h q[1];

measure q -> c;
