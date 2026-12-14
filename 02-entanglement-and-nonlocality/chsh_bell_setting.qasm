// CHSH Bell inequality test basis setting (a' = -pi/2, b = -pi/4)
// Ideal correlation E(a', b) = +0.7071 with balanced marginals P(q0=0) = 0.50
OPENQASM 2.0;
include "qelib1.inc";

qreg q[2];
creg c[2];

h q[0];
cx q[0], q[1];
ry(-1.5707963268) q[0];
ry(-0.7853981634) q[1];

measure q -> c;
