import Std.Diagnostics.*;

operation Main() : (Result, Result) {
    // allocate two qubits, in the |00> state
    use (q1, q2) = (Qubit(), Qubit());

    // Put q1 into an even superposition of |0> and |1>
    H(q1);

    // entangle q1 and q2, making q2 depend on q1
    CNOT(q1, q2);

    // show the entangled state of the qubits
    DumpMachine();

    // measure q1 an q2 and store the results in m1 and m2
    let (m1, m2) = (M(q1), M(q2));

    // reset q1, q2 to the |0> state
    Reset(q1);
    Reset(q2);

    // return the measurement results
    return (m1, m2);
}