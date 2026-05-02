if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Host "Docker is not installed"
    exit 1
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git is not installed"
    exit 1
}

Write-Host "Starting Orquestra..."

if (!(Test-Path "orquestra-backend")) {
    Write-Host "Cloning backend..."
    git clone https://github.com/MartaCorVa/orquestra-backend.git
} else {
    Write-Host "Backend already exists"
}

if (!(Test-Path "orquestra-frontend")) {
    Write-Host "Cloning frontend..."
    git clone https://github.com/MartaCorVa/orquestra-frontend.git
} else {
    Write-Host "Frontend already exists"
}

Write-Host "Starting containers..."
docker compose up --build