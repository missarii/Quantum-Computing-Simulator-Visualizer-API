import { Controller, Get, Post, Body, Param } from '@nestjs/common';
import { QuantumGatesService, GateType, QuantumGate } from './quantum-gates.service';

@Controller('quantum-gates')
export class QuantumGatesController {
  constructor(private readonly quantumGatesService: QuantumGatesService) {}

  @Post('create')
  createGate(@Body() body: { type: GateType; qubits: number[]; params?: number[] }): QuantumGate {
    const { type, qubits, params } = body;
    switch (type) {
      case 'I':
        return this.quantumGatesService.I(qubits[0]);
      case 'X':
        return this.quantumGatesService.X(qubits[0]);
      case 'Y':
        return this.quantumGatesService.Y(qubits[0]);
      case 'Z':
        return this.quantumGatesService.Z(qubits[0]);
      case 'H':
        return this.quantumGatesService.H(qubits[0]);
      case 'S':
        return this.quantumGatesService.S(qubits[0]);
      case 'T':
        return this.quantumGatesService.T(qubits[0]);
      case 'RX':
        return this.quantumGatesService.RX(params[0], qubits[0]);
      case 'RY':
        return this.quantumGatesService.RY(params[0], qubits[0]);
      case 'RZ':
        return this.quantumGatesService.RZ(params[0], qubits[0]);
      case 'CNOT':
        return this.quantumGatesService.CNOT(qubits[0], qubits[1]);
      case 'CZ':
        return this.quantumGatesService.CZ(qubits[0], qubits[1]);
      case 'SWAP':
        return this.quantumGatesService.SWAP(qubits[0], qubits[1]);
      default:
        throw new Error(`Unknown gate type: ${type}`);
    }
  }
}

/**
 * Quantum Gates API Endpoints
 *
 * POST /quantum-gates/create - Create a new quantum gate
 * Request body: { type: GateType, qubits: number[], params?: number[] }
 *
 * Supported Gate Types:
 * - I: Identity gate (no operation)
 * - X: Pauli-X (bit flip)
 * - Y: Pauli-Y (bit and phase flip)
 * - Z: Pauli-Z (phase flip)
 * - H: Hadamard gate (creates superposition)
 * - S: S gate (phase gate)
 * - T: T gate (pi/4 gate)
 * - RX: Rotation around X axis (requires params)
 * - RY: Rotation around Y axis (requires params)
 * - RZ: Rotation around Z axis (requires params)
 * - CNOT: Controlled-NOT gate (two qubits)
 * - CZ: Controlled-Z gate (two qubits)
 * - SWAP: Swap gate (two qubits)
 */
