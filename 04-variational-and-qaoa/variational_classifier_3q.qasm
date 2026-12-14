// 3-qubit parameterized variational quantum classifier (VQC) circuit
OPENQASM 2.0;
include "qelib1.inc";

qreg q[3];
creg c[3];

// Feature encoding layer
ry(0.72) q[0];
ry(1.15) q[1];
ry(0.48) q[2];

// Entangling layer
cx q[0], q[1];
cx q[1], q[2];

// Trainable rotation layer
ry(-0.55) q[0];
rz(0.40) q[1];
rx(-0.85) q[2];

measure q -> c;
