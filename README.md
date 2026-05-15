# Orquestra - Full Stack Application

Orquestra is a web application for shift planning and fair workload distribution.

This repository contains the **full system setup**, including:
- Backend (FastAPI)
- Frontend (Vue 3)
- PostgreSQL database
- Docker configuration for full environment execution

---

## 🚀 Requirements

Make sure the following tools are installed:

- Docker Desktop 4.x or higher (or Docker Engine + Docker Compose v2)
- Docker Compose v2
- Git

The project was developed and tested using:

- Python 3.11
- Node.js 22
- PostgreSQL 16

---

## ⚡ Quick Start (Recommended)

The easiest way to run the application is using the provided scripts.

### 🐧 Linux / Mac

```bash
chmod +x start.sh
./start.sh
```

### 🪟 Windows (PowerShell)

```bash
.\start.ps1
```

These scripts will:

- Clone backend and frontend repositories (if not present)
- Build and start all services using Docker

---

## 🐳 Manual Execution (Docker)

If you prefer to run the system manually, follow these steps:

### 1. Clone backend and frontend repositories

```bash
git clone https://github.com/MartaCorVa/orquestra-backend.git
git clone https://github.com/MartaCorVa/orquestra-frontend.git
```

Make sure both folders are located in the same directory as `docker-compose.yml`.

### 2. Start the application

```bash
docker compose up --build
```

This method provides full control over the setup process and is useful for development or debugging purposes.

---

## 🌐 Application URLs

Once the application is running:

- Frontend: http://localhost:5173
- Backend API: http://localhost:8000
- API Documentation (Swagger): http://localhost:8000/docs

---

## 👤 Initial Seed Data

The database is automatically seeded on startup with demo data, including:

- Users
- Employees
- Contracts
- Schedules
- Shifts
- Assignments

The following administrator account can be used to access the application:

```text
Email: admin@orquestra.com
Password: admin123
```

The following employee account can be used to access the application:

```text
Email: marta@orquestra.com
Password: user123
```

---

## 🧱 Project Structure

```
orquestra/
├── docker-compose.yml
├── start.sh
├── start.ps1
├── orquestra-backend/
└── orquestra-frontend/
```

---

## 🔐 Environment Variables

The backend requires a `.env` file inside:

```bash
orquestra-backend/.env
```

An example configuration file is provided:

```bash
orquestra-backend/.env.example
```

Copy the example file and adjust the values if necessary before starting the application.

---

## 🗄️ Database

- PostgreSQL database runs inside Docker
- Data is persisted using Docker volumes
- Database is automatically initialized and seeded on startup

---

## 🧪 Notes

- The system is fully containerized and can be executed on any machine with Docker installed
- All dependencies are isolated inside Docker containers
- No manual installation of Python, Node.js or PostgreSQL is required
- The application follows a client-server architecture using a REST API

---

## 🛑 Stop the Application

To stop all running containers:

```bash
docker compose down
```

---

## ⚠️ Troubleshooting

If ports `5173` or `8000` are already in use, stop the conflicting services or modify the exposed ports in `docker-compose.yml`.

If Docker containers were previously created, rebuild them using:

```bash
docker compose up --build
```

This will rebuild the containers and refresh the application environment.

---

## 📌 Additional Information

- Backend repository: https://github.com/MartaCorVa/orquestra-backend
- Frontend repository: https://github.com/MartaCorVa/orquestra-frontend

---

## 🎯 Academic Context

This project has been developed as part of a Final Degree Project (TFG), focusing on:

- Shift planning automation
- Constraint validation
- Workload equity analysis
- Full-stack web development with modern technologies