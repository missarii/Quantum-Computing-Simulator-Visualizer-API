module.exports = {
  projects: [
    '<rootDir>/apps/api/jest.config.json',
    '<rootDir>/apps/web/jest.config.js'
  ],
  testEnvironment: 'node',
  collectCoverageFrom: [
    'apps/api/src/**/*.ts',
    '!apps/api/src/**/*.d.ts',
    '!apps/api/src/main.ts'
  ],
  coverageDirectory: 'coverage',
  coverageReporters: ['text', 'lcov', 'html'],
  testTimeout: 30000
};