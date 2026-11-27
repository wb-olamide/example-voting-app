# Example Voting App — DevOps Capstone

A DevOps capstone project demonstrating containerization, container security improvements, infrastructure as code, Kubernetes orchestration, Helm deployment management, and CI automation using GitHub Actions.

## Project Overview

The Example Voting App consists of multiple services:

- **Vote:** Frontend where users submit votes.
- **Result:** Frontend displaying voting results.
- **Worker:** Processes votes and transfers data between services.
- **Redis:** Stores incoming votes temporarily.
- **PostgreSQL:** Stores voting data.

The project was enhanced with security improvements, Kubernetes deployment, Helm packaging, and automated CI validation.

## Architecture

![Project Architecture](architecture.excalidraw.png)

### Application Flow

1. Users submit votes through the Vote application.
2. Votes are stored temporarily in Redis.
3. The Worker processes votes.
4. Processed votes are stored in PostgreSQL.
5. Users view results through the Result application.

## Technology Stack

| Technology | Purpose |
|---|---|
| Docker | Containerization |
| Docker Compose | Local multi-container environment |
| Kubernetes | Container orchestration |
| Kind | Local Kubernetes cluster |
| Helm | Kubernetes application packaging and deployment |
| Terraform | Infrastructure as Code |
| AWS | Cloud infrastructure exploration |
| GitHub Actions | CI automation |
| Trivy | Container vulnerability scanning |
| Node.js | Result application |
| Python / Flask | Vote application |
| .NET | Worker application |
| Redis | Vote queue |
| PostgreSQL | Persistent database |

## Running Locally with Docker Compose

Requirements:

- Docker
- Docker Compose

Start the application:

```bash
docker compose up --build
