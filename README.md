# Express TypeScript Docker App

Simple Express server written in TypeScript and packaged to run with Docker Compose.

## Requirements

- Docker
- Docker Compose

## Run With Docker Compose

Start the application in the background:

```bash
docker compose up -d
```

The API will be available at:

```text
http://localhost:5000
```

## Flow Diagram

![Docker Compose app flow](docs/docker-compose-flow.svg)

## Available Endpoints

- `GET /` - returns a basic server status message.
- `GET /health` - returns a health check response.

Example:

```bash
curl http://localhost:5000/health
```

## Useful Docker Commands

View running containers:

```bash
docker compose ps
```

View application logs:

```bash
docker compose logs -f backend
```

Rebuild and start the app:

```bash
docker compose up -d --build
```

Stop the app:

```bash
docker compose down
```

## Local Development

Install dependencies:

```bash
npm install
```

Run the TypeScript server in watch mode:

```bash
npm run dev
```

Build the project:

```bash
npm run build
```

Start the compiled app:

```bash
npm start
```

By default, local development runs on port `3000`. The Docker container sets `PORT=5000`.
