import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma.service';

@Injectable()
export class CircuitsService {
  constructor(private prisma: PrismaService) {}

  async create(name: string, qubitCount: number, classicalBitCount: number = 0) {
    return this.prisma.circuit.create({
      data: { name, qubitCount, classicalBitCount },
    });
  }

  async findAll() {
    return this.prisma.circuit.findMany();
  }

  async findOne(id: string) {
    return this.prisma.circuit.findUnique({
      where: { id },
    });
  }

  async update(id: string, data: { name?: string; description?: string; status?: string; circuitConfig?: any }) {
    return this.prisma.circuit.update({
      where: { id },
      data,
    });
  }

  async delete(id: string) {
    return this.prisma.circuit.delete({
      where: { id },
    });
  }
}