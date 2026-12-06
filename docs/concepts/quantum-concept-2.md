# Quantum Computing Concept 2 — Superposition and Measurement

## Overview

This document introduces two foundational principles of quantum computing: **quantum superposition** and **quantum measurement**. Together they explain how a quantum computer can represent and extract information from qubits.

## 1. Quantum Superposition

A classical bit is either `0` or `1`. A qubit, by contrast, can exist in a linear combination of both states at the same time:

```text
|ψ⟩ = α|0⟩ + β|1⟩
```

where `α` and `β` are complex probability amplitudes satisfying:

```text
|α|² + |β|² = 1
```

- `|α|²` is the probability of measuring the qubit in state `|0⟩`
- `|β|²` is the probability of measuring the qubit in state `|1⟩`

### Example

A qubit in an equal superposition has `α = β = 1/√2`:

```text
|ψ⟩ = (|0⟩ + |1⟩) / √2
```

Measuring this qubit yields `0` or `1` with 50% probability each.

## 2. Quantum Measurement

Measurement collapses a qubit's superposition into a single classical outcome:

- Before measurement: the qubit holds a continuum of possible states (superposition).
- After measurement: the qubit is in either `|0⟩` or `|1⟩`, and the superposition is destroyed.

Measurement is irreversible, and the outcome is probabilistic according to the squared amplitudes above.

## 3. Visualizing on the Bloch Sphere

The state of a single qubit can be represented as a point on the surface of the **Bloch sphere**:

- North pole: `|0⟩`
- South pole: `|1⟩`
- Equator: equal superpositions (e.g., `|+⟩ = (|0⟩ + |1⟩) / √2`)

Quantum gates rotate the state vector around the sphere, while measurement projects it onto an axis.

## 4. Why It Matters

Superposition enables a quantum register of `n` qubits to represent `2ⁿ` states simultaneously, which is the basis for quantum parallelism. Measurement is how we read classical results out of a quantum computation.

---

*Concept 2 of the quantum computing documentation series.*
