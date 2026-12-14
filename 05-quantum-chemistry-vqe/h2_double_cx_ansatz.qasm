// 2-qubit double-CX UCCSD-style variational ansatz
OPENQASM 2.0;
include "qelib1.inc";

qreg q[2];
creg c[2];

ry(0.6000) q[0];
ry(1.1000) q[1];
cx q[0], q[1];
rz(0.8000) q[1];
cx q[0], q[1];
rx(0.5000) q[0];

measure q -> c;
