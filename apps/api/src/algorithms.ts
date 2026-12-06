export interface QuantumAlgorithm {
  name: string;
  description: string;
  qubitsRequired: number;
  classicalBits?: number;
  circuitDepth?: number;
  complexity?: 'O(1)' | 'O(n)' | 'O(log n)' | 'O(n log n)' | 'O(n^2)' | 'O(2^n)';
}

export interface AlgorithmConfig {
  algorithmId: string;
  iterations?: number;
  optimizationLevel?: 'none' | 'basic' | 'full';
}
