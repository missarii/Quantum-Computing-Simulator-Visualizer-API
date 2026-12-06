import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { PrismaService } from './prisma.service';
import { UsersModule } from './users/users.module';
import { ProjectsModule } from './projects/projects.module';
import { CircuitsModule } from './circuits/circuits.module';
import { ExperimentsModule } from './experiments/experiments.module';
import { SimulationsModule } from './simulations/simulations.module';
import { AuthModule } from './auth/auth.module';
import { QuantumGatesModule } from './quantum-gates/quantum-gates.module';

@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
      envFilePath: '.env',
    }),
    UsersModule,
    ProjectsModule,
    CircuitsModule,
    ExperimentsModule,
    SimulationsModule,
    AuthModule,
    QuantumGatesModule,
  ],
  providers: [PrismaService],
})
export class AppModule {}

/**
 * Interface for quantum algorithm configuration
 * Provides structured input for quantum algorithm execution
 */
export interface QuantumAlgorithmConfig {
  algorithmName: string;
  numberOfQubits: number;
  parameters?: Record<string, number | string>;
  maxDepth?: number;
  optimizationLevel?: 'none' | 'basic' | 'full';
}
