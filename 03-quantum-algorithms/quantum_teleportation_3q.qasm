// 3-qubit quantum teleportation circuit (deferred-measurement form)
// Teleports a non-trivial state prepared on q[0] onto q[2]
OPENQASM 2.0;
include "qelib1.inc";

qreg q[3];
creg c[3];

// Prepare payload state on q[0]
ry(0.8) q[0];

// Create Bell pair between q[1] and q[2]
h q[1];
cx q[1], q[2];

// Bell-basis projection on q[0], q[1]
cx q[0], q[1];
h q[0];

measure q -> c;
