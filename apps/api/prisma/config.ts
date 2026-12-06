/*
Prisma configuration for version 5+
*/

const config = {
  "dataSources": {
    "db": {
      "provider": "postgresql",
      "url": process.env.DATABASE_URL
    }
  }
};

export default config;