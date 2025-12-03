# NestJS SQLite App

A minimal NestJS application with SQLite database persistence using Docker volumes.

## Project Structure

```
├── src/
│   ├── main.ts           # Application entry point
│   ├── app.module.ts     # Root module with TypeORM configuration
│   ├── app.controller.ts # REST API endpoints
│   ├── app.service.ts    # Business logic
│   └── user.entity.ts    # User entity
├── Dockerfile            # Container configuration
├── run.sh                # Automated setup and run script
├── package.json
└── tsconfig.json
```

## Quick Start

Run the entire setup with one command:

```bash
./run.sh
```

This script will:

1. Clean up any existing containers
2. Create the SQLite volume
3. Build the Docker image
4. Start the container with volume persistence

## Manual Installation

If you prefer to run commands manually:

```bash
npm install
```

## Running Locally (without Docker)

```bash
npm run start:dev
```

## Docker Instructions (Manual)

### 1. Build the Docker image

```bash
docker build -t nestjs-sqlite-app .
```

### 2. Create a volume for SQLite persistence

```bash
docker volume create sqlite-data
```

### 3. Run the container with the volume

```bash
docker run --name nestjs-sqlite-app \
  -v sqlite-data:/sql-directory \
  -p 3000:3000 \
  nestjs-sqlite-app
```

### 4. Stop and restart the container

```bash
# Stop the container
docker stop nestjs-sqlite-app

# Restart it later (data persists!)
docker start nestjs-sqlite-app

# Or remove and recreate with same volume
docker rm nestjs-sqlite-app
docker run --name nestjs-sqlite-app \
  -v sqlite-data:/sql-directory \
  -p 3000:3000 \
  nestjs-sqlite-app
```

## API Endpoints

- `GET /` - Hello World message
- `GET /users` - Get all users
- `POST /users` - Create a new user (Body: `{ "name": "John", "email": "john@example.com" }`)

## Testing the Volume Persistence

1. **Create some users:**

   ```bash
   curl -X POST http://localhost:3000/users \
     -H "Content-Type: application/json" \
     -d '{"name": "John Doe", "email": "john@example.com"}'

   curl -X POST http://localhost:3000/users \
     -H "Content-Type: application/json" \
     -d '{"name": "Jane Smith", "email": "jane@example.com"}'
   ```

2. **Verify users exist:**

   ```bash
   curl http://localhost:3000/users
   ```

3. **Stop and remove the container:**

   ```bash
   docker stop nestjs-sqlite-app
   docker rm nestjs-sqlite-app
   ```

4. **Run the container again with the same volume:**

   ```bash
   docker run --name nestjs-sqlite-app \
     -v sqlite-data:/sql-directory \
     -p 3000:3000 \
     nestjs-sqlite-app
   ```

5. **Verify the users are still there:**

   ```bash
   curl http://localhost:3000/users
   ```

   You should see the same users! This proves the SQLite database persisted across container recreations.

## Cleanup

To completely remove everything:

```bash
# Stop and remove container
docker stop nestjs-sqlite-app
docker rm nestjs-sqlite-app

# Remove the volume (this deletes the database)
docker volume rm sqlite-data

# Remove the image
docker rmi nestjs-sqlite-app
```
