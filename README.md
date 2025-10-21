# Go Docker App 🚀

This is a simple Go web application that runs inside a Docker container.

## 🧩 Project Overview
The app starts a web server on port **8080** and displays a simple message:
Hello, World! 👋 This is a Go app running in Docker.

## 🐳 Docker Image
Docker Hub image link:  
👉 [https://hub.docker.com/r/nadareda9/go-docker-app](https://hub.docker.com/r/nadareda9/go-docker-app)

## 🛠️ How to Run Locally
```bash
docker pull nadareda9/go-docker-app:latest
docker run -p 8080:8080 nadareda9/go-docker-app
