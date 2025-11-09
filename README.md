# DevOps Assignment - Git and Docker Demonstration

This project demonstrates essential DevOps practices including Git version control and Docker containerization.

## Project Structure

```
bits-assignment/
├── index.html          # Home page
├── about.html          # About page
├── contact.html        # Contact page
├── Dockerfile          # Docker configuration
├── .gitignore         # Git ignore file
└── README.md          # This file
```

## Question 1: Git Version Control

### Step 1: Initialize Git Repository

```bash
# Navigate to the project directory
cd bits-assignment

# Initialize a new Git repository
git init
```

**What this does:** Creates a new Git repository in the current directory. This sets up the `.git` folder that tracks all version control information.

**Screenshot:** Take a screenshot showing the output: "Initialized empty Git repository in ..."

---

### Step 2: Check Repository Status

```bash
# Check the status of your repository
git status
```

**What this does:** Shows which files are tracked, untracked, modified, or staged for commit. Initially, all HTML files will show as "Untracked files".

**Screenshot:** Take a screenshot showing the untracked files.

---

### Step 3: Add Files to Staging Area

```bash
# Add all files to staging area
git add .

# Or add specific files
git add index.html about.html contact.html Dockerfile .gitignore
```

**What this does:** Stages files for commit. The files are now in the "staging area" and ready to be committed.

**Screenshot:** Take a screenshot of `git status` after adding files (should show "Changes to be committed").

---

### Step 4: Make Your First Commit

```bash
# Commit the staged files
git commit -m "Initial commit: Add web application files"
```

**What this does:** Creates a snapshot of your project at this point in time. The `-m` flag allows you to add a commit message.

**Screenshot:** Take a screenshot showing the commit output with the commit hash.

---

### Step 5: View Commit History

```bash
# View commit log
git log

# View commit log in one line format
git log --oneline

# View commit log with graph
git log --oneline --graph
```

**What this does:** Shows the history of all commits in the repository, including commit messages, authors, and timestamps.

**Screenshot:** Take a screenshot of the commit log.

---

### Step 6: Create and Switch Branches

```bash
# Create a new branch
git branch feature-branch

# List all branches
git branch

# Switch to the new branch
git switch feature-branch

# Or use the older command
git checkout feature-branch
```

**What this does:** 
- `git branch` creates a new branch without switching to it
- `git switch` switches to a different branch (newer Git command)
- `git checkout` is the older way to switch branches

**Screenshot:** Take screenshots showing:
1. Branch creation
2. Branch listing (with asterisk showing current branch)
3. Switching branches

---

### Step 7: Make Changes and Commit on Branch

```bash
# Make a small change to a file (edit index.html)
# Then add and commit
git add index.html
git commit -m "Update home page on feature branch"

# Switch back to main branch
git switch main
```

**Screenshot:** Take screenshots of commits on different branches.

---

## Question 1c: GitHub Integration

### Step 1: Create GitHub Account and Repository

1. Go to [GitHub.com](https://github.com) and create an account (if you don't have one)
2. Click the "+" icon in the top right and select "New repository"
3. Name it (e.g., "bits-assignment" or "devops-assignment")
4. Choose Public or Private
5. **DO NOT** initialize with README, .gitignore, or license (since we already have files)
6. Click "Create repository"

### Step 2: Connect Local Repository to GitHub

```bash
# Add remote repository (replace YOUR_USERNAME and REPO_NAME)
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Verify remote was added
git remote -v
```

**Screenshot:** Take a screenshot of `git remote -v` output.

### Step 3: Push to GitHub

```bash
# Push main branch to GitHub
git push -u origin main

# If your default branch is named 'master', use:
git push -u origin master
```

**What this does:** Uploads your local repository to GitHub. The `-u` flag sets up tracking so future pushes can just use `git push`.

**Screenshot:** Take screenshots of:
1. The push command output
2. Your GitHub repository page showing the files

---

## Question 2: Docker Containerization

### Step 1: Create Dockerfile

The Dockerfile is already created in this project. It uses nginx to serve the HTML files.

**Dockerfile Explanation:**
- `FROM nginx:alpine` - Uses lightweight nginx image as base
- `COPY *.html /usr/share/nginx/html/` - Copies HTML files to nginx web directory
- `EXPOSE 80` - Exposes port 80 for web traffic

### Step 2: Build Docker Image

```bash
# Build the Docker image (replace YOUR_DOCKERHUB_USERNAME)
docker build -t YOUR_DOCKERHUB_USERNAME/devops-assignment:latest .

# Verify image was created
docker images
```

**What this does:** 
- `-t` tags the image with a name
- `.` specifies the build context (current directory)
- Creates a Docker image containing your web application

**Screenshot:** Take screenshots of:
1. The build process output
2. `docker images` showing your new image

### Step 3: Test Image Locally

```bash
# Run the container
docker run -d -p 8080:80 --name devops-app YOUR_DOCKERHUB_USERNAME/devops-assignment:latest

# Check if container is running
docker ps

# View container logs
docker logs devops-app
```

**What this does:**
- `-d` runs container in detached mode (background)
- `-p 8080:80` maps host port 8080 to container port 80
- `--name` gives the container a name

**Screenshot:** Take screenshots of:
1. Container running (`docker ps`)
2. Application in browser at `http://localhost:8080`

### Step 4: Stop and Remove Container

```bash
# Stop the container
docker stop devops-app

# Remove the container
docker rm devops-app
```

---

## Question 2b: Push to Docker Hub

### Step 1: Create Docker Hub Account

1. Go to [Docker Hub](https://hub.docker.com)
2. Sign up for a free account
3. Verify your email

### Step 2: Login to Docker Hub

```bash
# Login to Docker Hub
docker login

# Enter your Docker Hub username and password when prompted
```

**Screenshot:** Take a screenshot of successful login.

### Step 3: Push Image to Docker Hub

```bash
# Push the image (replace YOUR_DOCKERHUB_USERNAME)
docker push YOUR_DOCKERHUB_USERNAME/devops-assignment:latest
```

**What this does:** Uploads your Docker image to Docker Hub, making it available for others to pull and use.

**Screenshot:** Take screenshots of:
1. The push command output
2. Your Docker Hub repository page showing the image

### Step 4: Verify on Docker Hub

1. Go to [hub.docker.com](https://hub.docker.com)
2. Navigate to your repository
3. Verify the image is listed

**Screenshot:** Take a screenshot of your Docker Hub repository.

---

## Question 2d: Container Deployment Demonstration

### Run Container from Docker Hub Image

```bash
# Pull and run the image (even if you already have it locally)
docker run -d -p 8080:80 --name devops-app YOUR_DOCKERHUB_USERNAME/devops-assignment:latest

# Verify it's running
docker ps

# Test in browser: http://localhost:8080
```

**Screenshot:** Take screenshots of:
1. Container running
2. Web application in browser showing all three pages

### Test All Pages

Navigate to:
- `http://localhost:8080/index.html` - Home page
- `http://localhost:8080/about.html` - About page
- `http://localhost:8080/contact.html` - Contact page

**Screenshot:** Take screenshots of each page in the browser.

---

## Submission Checklist

- [ ] Screenshots of all Git commands (init, status, add, commit, log, branch, switch)
- [ ] Screenshot of GitHub repository
- [ ] Screenshot of Docker build process
- [ ] Screenshot of Docker Hub repository
- [ ] Screenshots of running container
- [ ] Screenshots of web application in browser
- [ ] All source files (HTML, Dockerfile)
- [ ] GitHub repository link
- [ ] Docker Hub repository link
- [ ] Compiled Word/PDF document with all screenshots and explanations

---

## Quick Reference Commands

### Git Commands
```bash
git init                    # Initialize repository
git status                  # Check status
git add .                   # Stage all files
git commit -m "message"     # Commit changes
git log                     # View history
git branch                  # List branches
git branch <name>           # Create branch
git switch <name>           # Switch branch
git remote add origin <url> # Add remote
git push -u origin main     # Push to GitHub
```

### Docker Commands
```bash
docker build -t name:tag .              # Build image
docker images                           # List images
docker run -d -p 8080:80 name:tag      # Run container
docker ps                               # List running containers
docker stop <container>                 # Stop container
docker rm <container>                   # Remove container
docker login                            # Login to Docker Hub
docker push username/image:tag          # Push to Docker Hub
```

---

Good luck with your assignment! 🚀

