🚀 Overview

BrokenCrystals is a Node.js API with a frontend that simulates an e‑commerce‑style platform for collecting and trading digital crystals. The project integrates secure engineering practices, automated vulnerability scanning, and Docker‑based deployments.

This repository demonstrates:

Secure coding practices

CI/CD automation

SSDLC integration

Containerization with Docker

Security scanning using modern tools (Trivy, Snyk, CodeQL, Dependency‑Check)

OWASP‑aligned security posture

🏗️ Project Architecture

Frontend: HTML / CSS / JavaScript (or your chosen tech)

Backend: Node.js (Express.js)

Database: MongoDB

Deployment: Docker & Docker Compose

Security Tools Used:

Secrets Scanning: TuffyHog

SAST: CodeQL / SonarCloud / Snyk Code

SCA: Snyk / OWASP Dependency‑Check

Container Scanning: Trivy

DAST: OWASP ZAP

🔐 Security Features

BrokenCrystals incorporates multiple layers of security:

1. Authentication & Authorization

Secure password hashing using bcrypt

JWT‑based authentication

Role‑based access control

2. Input Validation & Sanitization

Server‑side validation for all forms

Prevention of XSS, SQLi, and injection attacks

3. Secure Configuration

Environment variables stored safely

Disallowed hard‑coded secrets

Helmet middleware for HTTP security headers

4. DevSecOps Pipeline (GitLab CI/CD)

Security checks run automatically:

Install → Test → Secret Scan → Build → SAST → SCA → Container Scan → DAST

🧪 Automated Security Scanning

The pipeline includes:

Secrets Scanning – TuffyHog

Detects exposed secrets, tokens, or credentials.

SAST – CodeQL / SonarCloud / Snyk Code

Finds insecure code patterns.

SCA – Snyk or OWASP Dependency‑Check

Identifies vulnerable dependencies.

Container Scan – Trivy

Scans images for CVEs.

DAST – OWASP ZAP

Scans the running containerized app for vulnerabilities.

📦 Docker Setup
Build and Run
docker compose build
docker compose up -d

Visit the application at:
http://localhost:3000

📂 Project Structure
brokencrystals/
├── src/
│ ├── controllers/
│ ├── routes/
│ ├── models/
│ ├── middleware/
│ └── config/
├── tests/
├── Dockerfile
├── docker-compose.yml
├── .gitlab-ci.yml
└── README.md
