# springboot-aws-devops-platform

Spring Boot 4.2.1 REST service containerized for AWS ECS 

## Project status

Currently implemented:

- [x] Spring Boot REST API
- [x] Automated tests
- [x] Multi-stage Docker build
- [x] Non-root container execution

## Directory overview

```text
.
├── application
│   ├── deploy.sh
│   ├── Dockerfile
│   ├── pom.xml
│   └── src
│       ├── main
│       └── test
└── README.md

```

## Architecture

A containerized Spring Boot REST API, built with a multi-stage Dockerfile and run as a non-root user.

```text
Client
  |
  |  HTTP (port 8080)
  v
Docker Container
  |
  v
Spring Boot Application
  ├── Embedded Tomcat
  |        |
  |        v
  └── REST API (MainController)
```

## Prerequisites

Java 21, Docker, Git

## Maven build instructions

```bash
cd application
./mvnw clean package
```
## Execute tests

```bash
cd application
./mvnw test
```

## API Endpoints

### Example Requests & Responses

#### 1. Application Info (`GET /` and `GET /api/info`)
Both endpoints return the same application metadata payload.

**Request:**
```bash
curl -i http://localhost:8080/api/info
```

**Response (`200 OK`):**
```json
{
  "app": "springboot-aws-devops-app",
  "version": "0"
}
```

#### 2. Health Check (`GET /health`)
Basic application availability endpoint returning the current application status

**Request:**
```bash
curl -i http://localhost:8080/health
```

**Response (`200 OK`):**
```json
{
  "status": "UP"
}
```

#### 3. Application Status (`GET /api/status`)
Returns the operational status and UTC timestamp

**Request:**
```bash
curl -i http://localhost:8080/api/status
```

**Response (`200 OK`):**
```json
{
  "status": "RUNNING",
  "timestamp": "2026-12-22T18:40:00.123456Z"
}
```

## Docker build instructions

```bash
cd application
docker build -t awsdevopsproject:v2 .
```

## Docker run instructions

```bash
cd application
docker run -p 8080:8080 awsdevopsproject:v2
```

## Environment Variables

| Variable                 | Default   | Description                                          |
|--------------------------|-----------|------------------------------------------------------|
| `SERVER_PORT`            | `8080`    | Port the application listens on inside the container |
| `SPRING_PROFILES_ACTIVE` | `default` | Active Spring Boot profile                           |

Use the `-e` flag with `docker run` to override default values (remember to update your `-p` port mapping if you change `SERVER_PORT`):

```bash
docker run --rm -p 9090:9090 \
  -e SERVER_PORT=9090 \
  -e SPRING_PROFILES_ACTIVE=prod \
  awsdevopsproject:v2
```





