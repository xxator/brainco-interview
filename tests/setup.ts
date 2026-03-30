// Jest test setup
// Add global test utilities, LocalStack connection checks, etc.

beforeAll(async () => {
  // Setup that runs once before all tests
  process.env.NODE_ENV = 'test';
  process.env.AWS_ENDPOINT = 'http://localhost:4566';
  process.env.AWS_REGION = 'us-east-1';
  process.env.AWS_ACCESS_KEY_ID = 'test';
  process.env.AWS_SECRET_ACCESS_KEY = 'test';
});

afterAll(async () => {
  // Cleanup after all tests
});
