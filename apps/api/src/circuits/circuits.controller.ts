import { Controller, Get, Post, Put, Delete, Body, Param, UseGuards } from '@nestjs/common';
import { CircuitsService } from './circuits.service';
import { JwtAuthGuard } from '../auth/jwt.guard';

@Controller('circuits')
@UseGuards(JwtAuthGuard)
export class CircuitsController {
  constructor(private readonly circuitsService: CircuitsService) {}

  @Post()
  async create(@Body() body: { name: string; qubitCount: number; classicalBitCount?: number }) {
    return this.circuitsService.create(body.name, body.qubitCount, body.classicalBitCount);
  }

  @Get()
  async findAll() {
    return this.circuitsService.findAll();
  }

  @Get(':id')
  async findOne(@Param('id') id: string) {
    return this.circuitsService.findOne(id);
  }

  @Put(':id')
  async update(@Param('id') id: string, @Body() body: { name?: string; description?: string; status?: string; circuitConfig?: any }) {
    return this.circuitsService.update(id, body);
  }

  @Delete(':id')
  async delete(@Param('id') id: string) {
    return this.circuitsService.delete(id);
  }

  @Get('algorithms')
  async listAlgorithms() {
    return [
      { name: 'Deutsch Jozsa', description: 'Determines if a function is constant or balanced' },
      { name: 'Bernstein-Vazirani', description: 'Finds a hidden string using quantum phase kickback' },
      { name: 'Grover', description: 'Quadratic speedup for unstructured search' },
      { name: 'Shor', description: 'Integer factorization in polynomial time' },
      { name: 'Quantum Fourier Transform', description: 'Basis for many quantum algorithms' },
    ];
  }
}
