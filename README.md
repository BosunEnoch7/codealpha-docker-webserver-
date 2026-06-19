# CodeAlpha Task 4 - Dockerized Web Server

Professional DevOps portfolio project by **Olatubosun Enoch David**.

**Role:** DevOps Engineer | AWS Cloud Engineer | Linux Systems Administrator

## Project Overview

This project demonstrates how to build, containerize, deploy, monitor, and troubleshoot a static web server using **Docker**, **Nginx**, and **Docker Compose**.

The application is a responsive landing page for **CodeAlpha DevOps Internship Task 4: Web Server using Docker**. It is packaged into a Docker image, served by Nginx inside a container, and exposed locally on port `8080`.

This project is designed to show practical DevOps skills, not only front-end output. It includes a custom Nginx configuration, Docker image build process, container lifecycle commands, health checks, troubleshooting steps, and GitHub-ready documentation.

## Recruiter Highlights

- Built a containerized web server using the official `nginx:alpine` image.
- Created a custom Dockerfile to package static application files.
- Configured Nginx for static file serving, gzip compression, security headers, logging, and health checks.
- Used Docker Compose to define repeatable container deployment.
- Added container health checks for operational visibility.
- Documented build, run, troubleshooting, and lifecycle commands for real-world maintainability.
- Prepared screenshot evidence for portfolio and internship submission.

## Architecture

```text
Browser
   |
   v
localhost:8080
   |
   v
Docker Container
   |
   v
Nginx Web Server
   |
   v
Static Website Files
```

The browser sends traffic to `localhost:8080` on the host machine. Docker maps that request to port `80` inside the container, where Nginx serves the static files from `/usr/share/nginx/html`.

## Technologies Used

| Technology | Purpose |
| --- | --- |
| Docker | Builds and runs the application inside a container |
| Nginx | Serves the static website files |
| Docker Compose | Defines and manages the container configuration |
| HTML | Provides the web page structure |
| CSS | Provides responsive styling and layout |

## Project Structure

```text
codealpha-docker-webserver/
|
+-- app/
|   +-- index.html
|   +-- css/
|   |   +-- style.css
|   +-- images/
|
+-- Docker/
|   +-- nginx.conf
|
+-- screenshots/
|   +-- docker-build.png
|   +-- docker-ps.png
|   +-- browser-output.png
|
+-- Dockerfile
+-- docker-compose.yml
+-- .dockerignore
+-- .gitignore
+-- README.md
```

## Installation

Install the following tools before running the project:

- Docker Desktop
- Git
- VS Code or another code editor

Verify Docker is installed:

```powershell
docker --version
```

Verify Docker Compose is available:

```powershell
docker compose version
```

Clone the repository:

```powershell
git clone https://github.com/YOUR-USERNAME/codealpha-docker-webserver.git
```

Move into the project directory:

```powershell
cd codealpha-docker-webserver
```

If you already opened this folder in VS Code, run all commands from the project root directory.

## Build Instructions

Build the Docker image manually:

```powershell
docker build -t codealpha-docker-webserver .
```

Confirm the image was created:

```powershell
docker images
```

Expected image name:

```text
codealpha-docker-webserver
```

## Run Instructions

### Option 1: Run With Docker Compose

This is the recommended method because it uses the settings in `docker-compose.yml`.

```powershell
docker compose up --build -d
```

Check the running container:

```powershell
docker ps
```

Open the application:

```text
http://localhost:8080
```

Stop and remove the Compose container:

```powershell
docker compose down
```

### Option 2: Run With Docker CLI

Run the container manually:

```powershell
docker run -d --name codealpha-task4-nginx-webserver -p 8080:80 codealpha-docker-webserver
```

Stop the container:

```powershell
docker stop codealpha-task4-nginx-webserver
```

Remove the container:

```powershell
docker rm codealpha-task4-nginx-webserver
```

## Screenshots

### Application Running

![Application Running](screenshots/browser-output.png)

### Docker Container Running

![Docker Container Running](screenshots/docker-ps.png)

### Docker Image Build

![Docker Image Build](screenshots/docker-build.png)

## Troubleshooting

Check all containers:

```powershell
docker ps -a
```

View container logs:

```powershell
docker logs codealpha-task4-nginx-webserver
```

Inspect container details:

```powershell
docker inspect codealpha-task4-nginx-webserver
```

Check container health:

```powershell
docker inspect --format='{{json .State.Health}}' codealpha-task4-nginx-webserver
```

Open a shell inside the container:

```powershell
docker exec -it codealpha-task4-nginx-webserver sh
```

Test the Nginx configuration:

```powershell
docker exec -it codealpha-task4-nginx-webserver nginx -t
```

List the files being served by Nginx:

```powershell
docker exec -it codealpha-task4-nginx-webserver ls /usr/share/nginx/html
```

Check whether port `8080` is already in use on Windows:

```powershell
netstat -ano | findstr :8080
```

If port `8080` is already in use, change the host port in `docker-compose.yml`:

```yaml
ports:
  - "8081:80"
```

Then open:

```text
http://localhost:8081
```

## Learning Outcomes

Through this project, I practiced and demonstrated how to:

- Build a Docker image using a Dockerfile.
- Deploy a static website using Nginx inside Docker.
- Use Docker Compose to simplify container deployment.
- Map host ports to container ports.
- Add and verify Docker health checks.
- Configure Nginx for static file serving, gzip compression, headers, logging, and health checks.
- Use Docker CLI commands to inspect, troubleshoot, stop, restart, and remove containers.
- Structure and document a DevOps project for GitHub and portfolio review.
