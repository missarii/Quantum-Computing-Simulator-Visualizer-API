import { Controller, Get, Post, Body, Param, UseGuards, Request } from '@nestjs/common';
import { SimulationsService } from './simulations.service';
import { JwtAuthGuard } from '../auth/jwt.guard';

@Controller('simulations')
@UseGuards(JwtAuthGuard)
export class SimulationsController {
  constructor(private readonly simulationsService: SimulationsService) {}

  @Post()
  async createJob(@Body() body: { circuitId: string; shotCount?: number }, @Request() req) {
    return this.simulationsService.createJob(body.circuitId, req.user.userId, body.shotCount);
  }

  @Get('jobs')
  async getUserJobs(@Request() req) {
    return this.simulationsService.getUserJobs(req.user.userId);
  }

  @Get('jobs/:id')
  async getJob(@Param('id') id: string, @Request() req) {
    return this.simulationsService.getJob(id, req.user.userId);
  }
}