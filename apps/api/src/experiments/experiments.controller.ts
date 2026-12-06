import { Controller, Get, Post, Put, Delete, Body, Param, UseGuards, Request } from '@nestjs/common';
import { ExperimentsService } from './experiments.service';
import { JwtAuthGuard } from '../auth/jwt.guard';

@Controller('experiments')
@UseGuards(JwtAuthGuard)
export class ExperimentsController {
  constructor(private readonly experimentsService: ExperimentsService) {}

  @Post()
  async create(@Body() body: { name: string; circuitId: string; description?: string }, @Request() req) {
    return this.experimentsService.create(body.name, req.user.userId, body.circuitId, body.description);
  }

  @Get()
  async findAll(@Request() req, @Param('circuitId') circuitId?: string) {
    return this.experimentsService.findAll(req.user.userId, circuitId);
  }

  @Get(':id')
  async findOne(@Param('id') id: string, @Request() req) {
    return this.experimentsService.findOne(id, req.user.userId);
  }

  @Put(':id')
  async update(@Param('id') id: string, @Body() body: { name?: string; description?: string }, @Request() req) {
    return this.experimentsService.update(id, req.user.userId, body);
  }

  @Delete(':id')
  async delete(@Param('id') id: string, @Request() req) {
    return this.experimentsService.delete(id, req.user.userId);
  }
}