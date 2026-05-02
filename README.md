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

- Docker
- Docker Compose
- Git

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

## ⚙️ Configuration

The backend uses environment variables defined in:

```
orquestra-backend/.env
```

Key variables include:

- `DATABASE_URL`
- `SECRET_KEY`
- `ALGORITHM`
- `ACCESS_TOKEN_EXPIRE_MINUTES`

---

## 🗄️ Database

- PostgreSQL database runs inside Docker
- Data is persisted using Docker volumes
- Database is automatically initialized and seeded on startup

---

## 🧪 Notes

- The system is fully containerized and can be executed on any machine with Docker installed
- No manual dependency installation (Node, Python, etc.) is required
- The application follows a client-server architecture using a REST API

---

## 📌 Additional Information

- Backend repository: https://github.com/MartaCorVa/orquestra-backend
- Frontend repository: https://github.com/MartaCorVa/orquestra-frontend

## 🎯 Academic Context

This project has been developed as part of a Final Degree Project (TFG), focusing on:

- Shift planning automation
- Constraint validation
- Workload equity analysis
- Full-stack web development with modern technologies