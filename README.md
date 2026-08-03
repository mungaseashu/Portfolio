# Aashish's Portfolio

A modern, clean, and fully responsive personal portfolio website showcasing projects, experience, skills, and contact details.

This project is fully dockerized and features a CI/CD pipeline that automatically builds, pushes to Docker Hub, and deploys to an AWS EC2 instance.

---

## 🚀 Features

- **Responsive Design**: Looks great on mobile, tablet, and desktop screens.
- **Modern Styling**: Styled using custom CSS with smooth scrolling, beautiful typography, and custom gradients.
- **Dockerized**: Containerized using a lightweight Nginx web server.
- **CI/CD Pipeline**: Automated workflows using GitHub Actions.

---

## 🛠️ Built With

- **HTML5 & CSS3**: Core markup and custom style layouts.
- **Nginx Alpine**: Light, secure, and production-ready static web hosting server in a Docker container.
- **GitHub Actions**: Continuous Integration and Deployment.
- **Docker Hub**: Container Registry.
- **AWS EC2**: Virtual server hosting the container.

---

## 💻 Running the Project Locally

You can run this project locally using either a simple local server or Docker.

### Option A: Using Docker (Recommended)

Ensure you have Docker installed, then run the following commands in the project root:

1. **Build the Docker Image**:
   ```bash
   docker build -t portfolio-site .
   ```

2. **Run the Container**:
   ```bash
   docker run -d -p 8080:80 --name portfolio-container portfolio-site
   ```

3. **View the Site**:
   Open your browser and navigate to `http://localhost:8080`.

### Option B: Open Directly
Simply open `index.html` in any web browser.

---

## ⛓️ CI/CD & Deployment Pipeline

Every time changes are pushed to the `main` branch, a GitHub Actions workflow (`deploy.yml`) is triggered to automate the deployment process:

1. **Build & Push**: Builds the Docker image and pushes it to Docker Hub under the tags `latest` and the unique `commit SHA`.
2. **Deploy to AWS EC2**: Logs into the target EC2 instance via SSH, pulls the newly pushed image, terminates the old container, and starts the updated container on port 80.

---

## ⚙️ CI/CD Configuration and Setup

To deploy this project to your own infrastructure:

### 1. Configure GitHub Secrets
Add the following secrets to your GitHub repository under **Settings > Secrets and variables > Actions**:

- `DOCKERHUB_USERNAME`: Your Docker Hub username.
- `DOCKERHUB_TOKEN`: Personal Access Token generated from your Docker Hub security settings.
- `AWS_EC2_HOST`: The Public IP or DNS of your AWS EC2 instance.
- `AWS_EC2_USERNAME`: The SSH login username (e.g., `ubuntu` or `ec2-user`).
- `AWS_EC2_SSH_KEY`: The contents of your private key file (`.pem`) used to connect to your instance.

### 2. Configure AWS EC2
Ensure the following commands are run on your EC2 instance:
- **Install Docker**:
  ```bash
  sudo apt-get update && sudo apt-get install docker.io -y
  ```
- **Allow User to Run Docker** (without `sudo`):
  ```bash
  sudo usermod -aG docker $USER
  ```
  *(Log out and log back in to apply changes)*

- **Security Group Inbound Rules**:
  Configure your security group to allow:
  - **SSH (Port 22)**: To allow GitHub Actions (or your IP) to deploy.
  - **HTTP (Port 80)**: To make the portfolio publicly accessible.
