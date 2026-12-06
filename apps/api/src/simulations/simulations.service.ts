import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma.service';

@Injectable()
export class SimulationsService {
  constructor(private prisma: PrismaService) {}

  async createJob(circuitId: string, userId: string, shotCount?: number) {
    return this.prisma.simulationJob.create({
      data: { circuitId, userId, shotCount },
    });
  }

  async getJob(id: string, userId: string) {
    return this.prisma.simulationJob.findFirst({
      where: { id, userId },
      include: { result: true },
    });
  }

  async getUserJobs(userId: string) {
    return this.prisma.simulationJob.findMany({
      where: { userId },
      include: { result: true },
    });
  }

  async updateJobStatus(id: string, status: string, errorMessage?: string) {
    return this.prisma.simulationJob.update({
      where: { id },
      data: { status, errorMessage, completedAt: status !== 'PENDING' ? new Date() : undefined },
    });
  }

  async saveResult(jobId: string, measurementCounts: any, probabilityDistribution: any, metadata: any = {}) {
    return this.prisma.simulationResult.create({
      data: {
        simulationJobId: jobId,
        measurementCounts,
        probabilityDistribution,
        executionMetadata: metadata,
      },
    });
  }
}