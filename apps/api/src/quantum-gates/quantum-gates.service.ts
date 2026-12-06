import { Injectable } from '@nestjs/common';

export type GateType = 'I' | 'X' | 'Y' | 'Z' | 'H' | 'S' | 'T' | 'RX' | 'RY' | 'RZ' | 'CNOT' | 'CZ' | 'SWAP';

export interface QuantumGate {
  type: GateType;
  qubits: number[];
  params?: number[];
}

@Injectable()
export class QuantumGatesService {
  // Basic single-qubit gates
  I(qubit: number): QuantumGate {
    return { type: 'I', qubits: [qubit] };
  }

  X(qubit: number): QuantumGate {
    return { type: 'X', qubits: [qubit] };
  }

  Y(qubit: number): QuantumGate {
    return { type: 'Y', qubits: [qubit] };
  }

  Z(qubit: number): QuantumGate {
    return { type: 'Z', qubits: [qubit] };
  }

  H(qubit: number): QuantumGate {
    return { type: 'H', qubits: [qubit] };
  }

  S(qubit: number): QuantumGate {
    return { type: 'S', qubits: [qubit] };
  }

  T(qubit: number): QuantumGate {
    return { type: 'T', qubits: [qubit] };
  }

  // Parameterized gates
  RX(theta: number, qubit: number): QuantumGate {
    return { type: 'RX', qubits: [qubit], params: [theta] };
  }

  RY(theta: number, qubit: number): QuantumGate {
    return { type: 'RY', qubits: [qubit], params: [theta] };
  }

  RZ(theta: number, qubit: number): QuantumGate {
    return { type: 'RZ', qubits: [qubit], params: [theta] };
  }

  // Multi-qubit gates
  CNOT(control: number, target: number): QuantumGate {
    return { type: 'CNOT', qubits: [control, target] };
  }

  CZ(control: number, target: number): QuantumGate {
    return { type: 'CZ', qubits: [control, target] };
  }

  SWAP(qubit1: number, qubit2: number): QuantumGate {
    return { type: 'SWAP', qubits: [qubit1, qubit2] };
  }

  /**
   * Get visualization data for a quantum gate
   * @param gate The quantum gate to visualize
   * @returns Visualization data including matrix representation
   */
  getVisualizationData(gate: QuantumGate): { matrix: any[][]; visualization: string } {
    const matrices: Record<GateType, any[][]> = {
      I: [[1, 0], [0, 1]],
      X: [[0, 1], [1, 0]],
      Y: [[0, -1], [1, 0]],
      Z: [[1, 0], [0, -1]],
      H: [[1 / Math.sqrt(2), 1 / Math.sqrt(2)], [1 / Math.sqrt(2), -1 / Math.sqrt(2)]],
      S: [[1, 0], [0, 'i']],
      T: [[1, 0], [0, Math.exp(1i * Math.PI / 4)]],
      RX: [],
      RY: [],
      RZ: [],
      CNOT: [
        [1, 0, 0, 0],
        [0, 1, 0, 0],
        [0, 0, 0, 1],
        [0, 0, 1, 0],
      ],
      CZ: [
        [1, 0, 0, 0],
        [0, 1, 0, 0],
        [0, 0, 1, 0],
        [0, 0, 0, -1],
      ],
      SWAP: [
        [1, 0, 0, 0],
        [0, 0, 1, 0],
        [0, 1, 0, 0],
        [0, 0, 0, 1],
      ],
    };

    return {
      matrix: matrices[gate.type] || [],
      visualization: `Quantum Gate: ${gate.type} on qubit(s): ${gate.qubits.join(', ')}`,
    };
  }
}
