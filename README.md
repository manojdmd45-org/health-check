# Sample Application - Secure Container Demo

A simple Flask web application demonstrating container security best practices with Trivy scanning and GitHub Container Registry.

## 🚀 Features

- ✅ **Flask Web Application** - Simple REST API with multiple endpoints
- ✅ **Docker Containerization** - Multi-stage build with security best practices
- ✅ **Trivy Security Scanning** - Automated vulnerability detection
- ✅ **GitHub Container Registry** - Automated image publishing
- ✅ **Self-Hosted Runners** - Runs on your Kubernetes cluster
- ✅ **GitHub Security Integration** - SARIF reports in Security tab

## 📋 Prerequisites

- GitHub account with access to GitHub Container Registry
- Self-hosted GitHub Actions runner (ARC) installed in your Kubernetes cluster
- Docker installed locally (for testing)

## 🏗️ Application Structure

```
sample-app/
├── app.py                      # Flask application
├── Dockerfile                  # Container image definition
├── requirements.txt            # Python dependencies
├── README.md                   # This file
└── .github/
    └── workflows/
        └── build-scan-push.yml # CI/CD pipeline
```

## 🔧 Local Development

### Run Locally

```bash
# Install dependencies
pip install -r requirements.txt

# Run the application
python app.py

# Test endpoints
curl http://localhost:8080/
curl http://localhost:8080/health
curl http://localhost:8080/info
```

### Build Docker Image Locally

```bash
# Build the image
docker build -t sample-app:local .

# Run the container
docker run -p 8080:8080 sample-app:local

# Test the container
curl http://localhost:8080/health
```

### Scan Locally with Trivy

```bash
# Install Trivy (on Linux/macOS)
# See: https://aquasecurity.github.io/trivy/latest/getting-started/installation/

# Scan your local image
trivy image sample-app:local

# Scan with specific severity levels
trivy image --severity HIGH,CRITICAL sample-app:local
```

## 🚀 Deployment to GitHub

### Step 1: Create Repository

```bash
# Create a new repository on GitHub (in your org)
# For example: https://github.com/YOUR-ORG/sample-app

# Initialize git
git init
git add .
git commit -m "Initial commit: Flask app with Trivy scanning"

# Add remote and push
git remote add origin https://github.com/YOUR-ORG/sample-app.git
git branch -M main
git push -u origin main
```

### Step 2: Enable GitHub Container Registry

GitHub Container Registry (GHCR) is automatically available. The workflow uses `GITHUB_TOKEN` with `packages: write` permission.

### Step 3: Trigger the Workflow

The workflow automatically runs on:
- ✅ Push to `main` or `develop` branches
- ✅ Pull requests to `main`
- ✅ Manual trigger (workflow_dispatch)

```bash
# Push code to trigger
git push origin main

# Or manually trigger from GitHub UI:
# Actions → Build, Scan & Push to GHCR → Run workflow
```

## 📊 CI/CD Pipeline

The GitHub Actions workflow performs:

1. **Checkout Code** - Gets the latest code
2. **Build Docker Image** - Creates container image
3. **Install Trivy** - Sets up security scanner
4. **Run Trivy Scan** - Scans for vulnerabilities
   - Generates 3 report formats: TXT, JSON, SARIF
   - Fails build if CRITICAL vulnerabilities found
5. **Upload Reports** - Saves scan results as artifacts
6. **GitHub Security Integration** - Uploads SARIF to Security tab
7. **Push to GHCR** - Publishes image (only if scan passes)

### Workflow Features

- 🏃 **Runs on self-hosted runner** in your Kubernetes cluster
- 🔍 **Trivy scanning** with multiple output formats
- 📊 **Vulnerability threshold** - Blocks CRITICAL vulnerabilities
- 📈 **Build summary** with security metrics
- 🔒 **GitHub Security tab integration**
- 📦 **Artifact retention** - 30 days

## 🔍 Viewing Scan Results

### 1. GitHub Actions UI

- Go to **Actions** tab in your repository
- Click on the workflow run
- View the "Run Trivy vulnerability scanner" step for detailed results

### 2. Download Artifacts

- In the workflow run, scroll to "Artifacts"
- Download `trivy-scan-results.zip`
- Contains: `trivy-report.txt`, `trivy-report.json`, `trivy-report.sarif`

### 3. GitHub Security Tab

- Go to **Security** → **Code scanning**
- View vulnerabilities detected by Trivy
- Filter by severity and status

### 4. Build Summary

- Each workflow run shows a summary with:
  - Image name and tags
  - Vulnerability counts by severity
  - Build status

## 🐳 Using the Published Image

After successful build and push:

```bash
# Pull the image from GHCR
docker pull ghcr.io/YOUR-ORG/sample-app:latest

# Run the container
docker run -p 8080:8080 ghcr.io/YOUR-ORG/sample-app:latest

# Deploy to Kubernetes
kubectl run sample-app --image=ghcr.io/YOUR-ORG/sample-app:latest --port=8080
kubectl expose pod sample-app --port=80 --target-port=8080

# Test the deployment
kubectl port-forward pod/sample-app 8080:8080
curl http://localhost:8080/health
```

## 📚 API Endpoints

### GET /
Returns welcome message and app info.

**Response:**
```json
{
  "message": "Welcome to Secure Container Demo!",
  "version": "1.0.0",
  "timestamp": "2026-02-10T14:32:00.000000",
  "environment": "development"
}
```

### GET /health
Health check endpoint for monitoring.

**Response:**
```json
{
  "status": "healthy",
  "service": "sample-app",
  "timestamp": "2026-02-10T14:32:00.000000"
}
```

### GET /info
Application information and features.

**Response:**
```json
{
  "app_name": "Sample Security App",
  "description": "Demonstrates container security scanning with Trivy",
  "features": [...],
  "security_scanning": "Trivy",
  "container_registry": "ghcr.io"
}
```

### POST /echo
Echo endpoint for testing POST requests.

**Request:**
```bash
curl -X POST http://localhost:8080/echo \
  -H "Content-Type: application/json" \
  -d '{"test": "data"}'
```

**Response:**
```json
{
  "received": {"test": "data"},
  "timestamp": "2026-02-10T14:32:00.000000"
}
```

## 🔒 Security Features

### Dockerfile Security
- ✅ Non-root user (UID 1000)
- ✅ Slim base image (smaller attack surface)
- ✅ No unnecessary packages
- ✅ Health check included
- ✅ Minimal layers

### Trivy Scanning
- ✅ Scans OS packages
- ✅ Scans application dependencies
- ✅ Detects HIGH and CRITICAL vulnerabilities
- ✅ Blocks deployment on CRITICAL findings
- ✅ Multiple report formats

### CI/CD Security
- ✅ Self-hosted runners (isolated environment)
- ✅ GitHub token with minimal permissions
- ✅ Security scanning before push
- ✅ SARIF integration with GitHub Security

## 🛠️ Customization

### Adjust Vulnerability Threshold

Edit `.github/workflows/build-scan-push.yml`:

```yaml
# Current: Fails on CRITICAL vulnerabilities
if [ "$CRITICAL_COUNT" -gt 0 ]; then
  exit 1
fi

# Option 1: Fail on HIGH or CRITICAL
if [ "$CRITICAL_COUNT" -gt 0 ] || [ "$HIGH_COUNT" -gt 5 ]; then
  exit 1
fi

# Option 2: Warning only (don't fail)
if [ "$CRITICAL_COUNT" -gt 0 ]; then
  echo "⚠️ Warning: Critical vulnerabilities found"
  # exit 1  # Commented out
fi
```

### Change Container Registry

```yaml
# Use Docker Hub instead of GHCR
env:
  REGISTRY: docker.io
  IMAGE_NAME: your-username/sample-app

# Update login action
- name: Log in to Docker Hub
  uses: docker/login-action@v3
  with:
    username: ${{ secrets.DOCKERHUB_USERNAME }}
    password: ${{ secrets.DOCKERHUB_TOKEN }}
```

### Add More Scan Types

```yaml
# Scan for misconfigurations
- name: Scan for misconfigurations
  run: trivy config --severity HIGH,CRITICAL .

# Scan filesystem
- name: Scan filesystem
  run: trivy fs --severity HIGH,CRITICAL .
```

## 📝 Troubleshooting

### Workflow fails: "No self-hosted runner available"

**Solution:** Ensure ARC is installed and running in your cluster:
```bash
kubectl get pods -n YOUR-NAMESPACE | grep runner
```

### Trivy installation fails

**Solution:** The runner needs sudo access or Trivy pre-installed. Alternative:
```yaml
# Use Trivy action instead
- name: Run Trivy scanner
  uses: aquasecurity/trivy-action@master
  with:
    image-ref: ${{ steps.meta.outputs.tags }}
    format: 'sarif'
    output: 'trivy-report.sarif'
```

### Image push fails: "denied: permission_denied"

**Solution:** Ensure repository visibility allows packages:
1. Go to repository Settings
2. Scroll to "Danger Zone"
3. Make repository public OR
4. Configure package permissions for GHCR

### CRITICAL vulnerabilities block push

**Solution:** Update base image or dependencies:
```dockerfile
# Update Python version
FROM python:3.11-slim  →  FROM python:3.12-slim

# Update dependencies in requirements.txt
flask==3.0.0  →  flask==3.1.0
```

## 🎓 Learning Resources

- **Trivy Documentation:** https://aquasecurity.github.io/trivy/
- **GHCR Documentation:** https://docs.github.com/packages
- **Docker Security:** https://docs.docker.com/engine/security/
- **GitHub Actions:** https://docs.github.com/actions

## 📄 License

MIT License - Feel free to use and modify!

## 🤝 Contributing

Contributions welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

---

**Built with ❤️ for secure containerization**
