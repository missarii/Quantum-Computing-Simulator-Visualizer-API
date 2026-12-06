import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma.service';

@Injectable()
export class ExperimentsService {
  constructor(private prisma: PrismaService) {}

  async create(name: string, userId: string, circuitId: string, description?: string) {
    return this.prisma.experiment.create({
      data: { name, userId, circuitId, description },
    });
  }

  async findAll(userId: string, circuitId?: string) {
    const where: any = { userId };
    if (circuitId) where.circuitId = circuitId;
    return this.prisma.experiment.findMany({ where });
  }

  async findOne(id: string, userId: string) {
    return this.prisma.experiment.findFirst({
      where: { id, userId },
    });
  }

  async update(id: string, userId: string, data: { name?: string; description?: string }) {
    return this.prisma.experiment.update({
      where: { id },
      data,
    });
  }

  async delete(id: string, userId: string) {
    return this.prisma.experiment.delete({
      where: { id },
    });
  }
}