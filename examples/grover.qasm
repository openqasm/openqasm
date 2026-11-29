/*
  * Example of Grover Algorithm
  * Version: OpenQASM 3.0 
*/

OPENQASM 3.0;
include "stdgates.inc";

gate oracle, a, b {
    cz a, b; /* If first qubit (a - mode: param) is 1, is applied a Z gate (phase inversion) in second parameter (b) */
}

gate diffuser, a, b {
    h a; /* Hadamard gate applied */
    h b; /* Hadamard gate applied */
    x a; /* Pauli-X gate applied (is such as quantum NOT) */
    x b; /* Pauli-X gate applied (is such as quantum NOT) */
    cz a, b; /* If first qubit (a - mode: param) is 1, is applied a Z gate (phase inversion) in second parameter (b) */
    x a; /* Pauli-X gate deapplied */
    x b; /* Pauli-X gate deapplied */
    h a; /* Computational Base */
    h b; /* Computational Base */
}

qubit [2] q; /* Quantum bits - mode: register */
bit [2] c; /* Classic bits - mode: register*/
reset q; /* q = 00 */
h q; /* Apply the Hadamard gate in all qubits of register q */
oracle q[0], q[1]; /* Calls the `mini-oracle` example */
diffuser q[0], q[1]; /* Calls the `mini-diffuser` example */
c = measure q; /* Collapse and result reading */