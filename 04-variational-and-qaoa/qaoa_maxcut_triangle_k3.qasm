// 3-qubit p=1 QAOA for Max-Cut on a 3-node triangle graph (K3)
OPENQASM 2.0;
include "qelib1.inc";

qreg q[3];
creg c[3];

h q[0];
h q[1];
h q[2];

// Cost layer: exp(-i * gamma * sum (1 - Z_i Z_j)/2)
cx q[0], q[1];
rz(-0.6000) q[1];
cx q[0], q[1];

cx q[1], q[2];
rz(-0.6000) q[2];
cx q[1], q[2];

cx q[0], q[2];
rz(-0.6000) q[2];
cx q[0], q[2];

// Mixer layer
rx(0.8000) q[0];
rx(0.8000) q[1];
rx(0.8000) q[2];

measure q -> c;
