# Docker Image Packaging Tutorial Guide

This guide will teach you how to package a Python project into a Docker image and export it as a portable compressed file (tar.gz).

## 🐳 Docker Preparation

Before starting the packaging process, you need to install and configure Docker on your system.

### Installation Commands:
```bash
sudo apt install docker.io
```

### Check Docker Status:
```bash
systemctl status docker
```
If it shows `Active: active (running)`, Docker is running normally.

### Start Docker Service:
```bash
sudo systemctl start docker
```
Use this command if Docker is not running.

### Enable Docker Auto-start:
```bash
sudo systemctl enable docker
```
Enable Docker to start automatically on boot.

### Check Docker Version:
```bash
sudo docker version
```

### Test Docker Installation:
```bash
sudo docker run hello-world
```
This command downloads the Docker test image and runs the hello-world sample program in a container.

If it runs successfully and displays "Hello from Docker!", the installation is successful and the network is working properly.
If it shows pull failure or network errors, you may need to change the image source as described in the packaging section.



## 📁 Project Directory Structure

```
your-project/
├── Dockerfile                 # Docker image build file
├── requirements.txt           # Python dependency package list
├── build_and_export.sh       # Build and export script
├── your-app/                 # Your application code
│   ├── main.py               # Main program entry
│   ├── utils/                # Utility functions
│   ├── config/               # Configuration files
│   └── ...
├── models/                   # Model files directory
│   ├── model_weights/        # Model weight files
│   └── model_configs/        # Model configuration files
├── inference/                # Inference code directory
│   ├── predict.py            # Main inference program
│   └── preprocess.py         # Data preprocessing
└── README.md                 # Project documentation

## 📂 Project File Description

### 🐳 Dockerfile
Defines the build rules and runtime environment for the Docker image, including base image, dependency installation, code copying, environment variable configuration, and security settings.

### 📋 requirements.txt
Lists the Python dependency packages and their versions required by the project, including machine learning frameworks, data processing, visualization, and other commonly used libraries.

### 🔧 build_and_export.sh
Automated script for building Docker images and exporting them as compressed files, supporting one-click build process and complete error handling.

### 📁 models/
Standardized directory for storing model files and weights, including model weight files and configuration files.

### 📁 inference/
Directory for storing inference-related code, including the main inference program and data preprocessing module.

### 📖 README.md
Project documentation and usage instructions, containing a complete Docker packaging tutorial guide and best practices.

## 🔄 File Creation Process

### 📋 Step 1: Create Project Basic Structure
```bash
mkdir your-project
cd your-project
mkdir your-app
```

### 📋 Step 2: Create requirements.txt
```bash
# Method 1: Manual creation
touch requirements.txt
# Edit the file and add dependency packages

# Method 2: Export from existing environment
pip freeze > requirements.txt

# Method 3: Auto-generate using pipreqs
pip install pipreqs
pipreqs . --force
```

### 📋 Step 3: Create Dockerfile
```bash
# Create Dockerfile
touch Dockerfile
# For detailed content, please refer to the Dockerfile file in the project
```

### 📋 Step 4: Create Build Script
```bash
# Create build script
touch build_and_export.sh
chmod +x build_and_export.sh
# For detailed content, please refer to the build_and_export.sh file in the project
```

### 📋 Step 5: Create .dockerignore
```bash
# Create .dockerignore file
touch .dockerignore

# Add common ignore items:
cat > .dockerignore << 'EOF'
__pycache__
*.pyc
*.pyo
*.pyd
.Python
env
pip-log.txt
pip-delete-this-directory.txt
.tox
.coverage
.coverage.*
.cache
nosetests.xml
coverage.xml
*.cover
*.log
.git
.mypy_cache
.pytest_cache
.hypothesis
EOF
```

### 🔄 Complete Flow Chart
```
Start Project
    ↓
📁 Step 1: Create project directory structure
    ↓
📋 Step 2: Create requirements.txt (3 methods)
    ↓
🐳 Step 3: Create Dockerfile
    ↓
🔧 Step 4: Create build_and_export.sh
    ↓
🚫 Step 5: Create .dockerignore
    ↓
✅ Project structure complete
    ↓
🚀 Step 6: Run build script
    ↓
📦 Generate Docker image
    ↓
💾 Export as compressed file
```



## 🚀 Usage Steps

### 1. Prepare Project Files
Ensure your project contains the following files:
- `Dockerfile`: Image build configuration
- `requirements.txt`: Python dependency list
- `build_and_export.sh`: Build script
- Your application code

### 2. Modify Configuration Files
Modify according to your project requirements:
- Image name and path in `Dockerfile`
- `DOCKER_TAG` in `build_and_export.sh` for this competition is "toothfairy3-multiinstance-algorithm"
- Dependency packages in `requirements.txt`

### 3. Build Image
```bash
# Give script execution permissions
chmod +x build_and_export.sh

# Run build script
./build_and_export.sh
```

### 4. Verify Results
After successful build, you will get:
- Compressed file: `your-app-name.tar.gz`

### 5. Import and Use
```bash
# Import image
docker load < your-app-name.tar.gz

# Run container
docker run -v /host/input:/input -v /host/output:/output your-app-name
```
