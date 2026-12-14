// 2-qubit LiH active-space trial state ansatz
OPENQASM 2.0;
include "qelib1.inc";

qreg q[2];
creg c[2];

x q[0];
ry(0.3100) q[1];
cx q[1], q[0];
rz(-0.1800) q[0];

measure q -> c;
