# Quantum Computing Concept 1 — Qubits

This document introduces the fundamental unit of quantum information: the qubit.

## What is a Qubit?

A qubit (quantum bit) is the quantum analog of a classical bit. While a classical bit can be in one of two definite states (`0` or `1`), a qubit can exist in a superposition of both states simultaneously.

## Qubit State Notation

A qubit's state is represented using Dirac notation:

```text
|ψ⟩ = α|0⟩ + β|1⟩
```

where:
- `|ψ⟩` is the quantum state vector
- `|0⟩` and `|1⟩` are the basis states (analogous to classical `0` and `1`)
- `α` and `β` are complex probability amplitudes

## Probability Normalization

The amplitudes must satisfy:

```text
|α|² + |β|² = 1
```

This ensures that the total probability of all possible measurement outcomes equals 100%.

## Measurement

When measured, a qubit in superposition collapses to either `|0⟩` or `|1⟩`:
- Probability of measuring `|0⟩`: `|α|²`
- Probability of measuring `|1⟩`: `|β|²`

## Equal Superposition

A common case is the equal superposition state:

```text
|+⟩ = (|0⟩ + |1⟩) / √2
```

Measuring this state yields `0` or `1` with 50% probability each.

## Why Qubits Matter

- **Exponential state space**: n qubits can represent 2ⁿ states simultaneously
- **Quantum parallelism**: Enables evaluation of a function on all 2ⁿ inputs in one step
- **Quantum gates**: Operations that rotate the state on the Bloch sphere

---

*First concept in the quantum computing documentation series.*
