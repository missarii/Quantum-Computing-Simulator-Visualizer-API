import { Module } from '@nestjs/common';
import { QuantumGatesService } from './quantum-gates.service';
import { QuantumGatesController } from './quantum-gates.controller';

@Module({
  providers: [QuantumGatesService, QuantumGatesController],
  controllers: [QuantumGatesController],
  exports: [QuantumGatesService],
})
export class QuantumGatesModule {}
