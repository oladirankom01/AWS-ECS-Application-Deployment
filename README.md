# DevOps Challenge 1 — React & Express on AWS

<img src="images/DevOps Tech Challenge 1 — End-to-End AWS Architecture.png"/>

## Project Objective

The objective of this project is to design, implement, and validate a scalable, secure, and automated cloud deployment solution on AWS for a full-stack application consisting of a React frontend and an Express.js backend.

This project demonstrates the integration of modern DevOps practices, Infrastructure as Code (IaC), containerization, CI/CD automation, and cloud security principles to achieve reliable application deployments with minimal manual intervention.

### Key Objectives

- **Containerization:** Package frontend and backend applications using Docker and store container images in Amazon ECR.
- **Infrastructure as Code:** Provision repeatable AWS infrastructure using Terraform.
- **Container Orchestration:** Deploy and manage applications using Amazon ECS Fargate.
- **Load Balancing:** Implement an Application Load Balancer to distribute traffic and enable path-based routing.
- **CI/CD Automation:** Configure Jenkins to automatically build, distribute, and deploy application updates from GitHub.
- **Cloud Security:** Implement least-privilege IAM policies, role-based authentication, and restricted network access.
- **Scalability and Elasticity:** Configure and validate CPU-based ECS autoscaling under increased application demand.
- **Performance Monitoring:** Utilize Amazon CloudWatch and ApacheBench to monitor resource utilization, measure application performance, and validate scaling behavior.

## Phase 1 — Clone and Run the React Frontend and Express Backend Locally

### Objective

Clone the GitHub repository onto a Windows computer, install the required application dependencies, start the Express backend and React frontend, and verify successful communication between both applications.

By the end of this phase, the frontend should display `SUCCESS:` followed by a Globally Unique Identifier (GUID) returned by the backend.

### 1.1 Prerequisites

Ensure the following tools are installed before proceeding:

| Tool | Version | Purpose |
| --- | --- | --- |
| Git | Any compatible version | Version control and repository cloning |
| Node.js | 16.20.2 | JavaScript runtime environment |
| npm | 8.19.4 | Application dependency management |
| Visual Studio Code | Any compatible version | Code editing and terminal access |
| Git Bash | Any compatible version | Command-line interface |

Installation resources:

- [Git](https://git-scm.com/downloads)
- [Node.js](https://nodejs.org/en/download)
- [Visual Studio Code](https://code.visualstudio.com/)
- [NVM for Windows](https://github.com/coreybutler/nvm-windows)

Verify that the required tools are installed:

```bash
git --version
node --version
npm --version
```

The Node.js and npm versions used for this project were:

```text
node: v16.20.2
npm: 8.19.4
```

If using NVM for Windows, install and activate the compatible Node.js version:

```bash
nvm install 16.20.2
nvm use 16.20.2
```

Verify the active versions:

```bash
node --version
npm --version
```

---

### 1.2 Clone the GitHub Repository

Navigate to the directory where the project will be stored:

> Replace the directory above with your preferred working directory.

Clone the repository:

```bash
git clone https://github.com/oladirankom01/devops-code-challenge1.git
```

Navigate into the project directory:

```bash
cd devops-code-challenge1
```

Verify the repository contents:

```bash
ls
```

The `git clone` command downloads a local copy of the repository, including its source code and Git history.

The completed project contains the following basic directory structure:

```text
devops-code-challenge1/
│
├── backend/
│   ├── config.js
│   ├── index.js
│   ├── package.json
│   └── package-lock.json
│
├── frontend/
│   ├── public/
│   ├── src/
│   ├── package.json
│   └── package-lock.json
│
├── terraform/
├── Jenkinsfile
├── README.md
└── .gitignore
```

---

### 1.3 Configure the Application for Local Development

Before starting the applications, verify that the frontend and backend configuration files are configured correctly for local communication.

#### Frontend Configuration

Open the following file:

```text
frontend/src/config.js
```

Configure the backend API URL:

```javascript
export const API_URL = 'http://localhost:8080/'
export default API_URL
```

This configuration tells the React frontend where to send HTTP requests to the Express backend.

> **Important:** The completed repository uses `/api/guid` for the AWS deployment architecture. Temporarily change the API URL to `http://localhost:8080/` when reproducing this local development phase without a development proxy. Restore the production configuration before deploying to AWS.

#### Backend Configuration

Open the following file:

```text
backend/config.js
```

Verify the following configuration:

```javascript
module.exports = {
    CORS_ORIGIN: 'http://localhost:3000'
}
```

---

### 1.4 Install and Run the Express Backend

The backend must be started first because the frontend depends on it to retrieve the GUID.

From the project root directory, navigate into the backend directory:

```bash
cd backend
```

Install the application dependencies:

```bash
npm ci
```

The `npm ci` command installs the dependency versions specified in the `package-lock.json` file, ensuring a consistent and repeatable installation.

Start the backend application:

```bash
npm start
```

This executes the following command defined in `backend/package.json`:

```bash
node index.js
```

The Express backend should now be listening on port 8080.

Expected terminal output:

```text
{ CORS_ORIGIN: 'http://localhost:3000' }
http://localhost:3000
Backend started on 8080. ctrl+c to exit
```

#### Verify the Backend

Open a web browser and navigate to:

http://localhost:8080

Alternatively, use the following command from a separate terminal:

```bash
curl http://localhost:8080
```

The backend should return a JSON response containing a GUID.

Example response:

```json
{
    "id": "550e8400-e29b-41d4-a716-446655440000"
}
```

The actual GUID will differ from the example above. The backend generates a UUID when the application starts and returns it in subsequent GET responses.

This confirms that:

- The backend application is running successfully.
- Port 8080 is accessible.
- The backend can process HTTP GET requests.
- The backend can return a valid JSON response.

Leave the backend terminal running before proceeding to the next step.

---

### 1.5 Install and Run the React Frontend

Open a second Git Bash terminal in Visual Studio Code.

From the project root directory, navigate into the frontend directory:

```bash
cd frontend
```

Install the frontend dependencies:

```bash
npm ci
```

Start the React application:

```bash
npm start
```

This executes the following command defined in `frontend/package.json`:

```bash
react-scripts start
```

The React development server should now be running on port 3000.

Expected terminal output:

```text
Compiled successfully!

You can now view frontend in the browser.

Local: http://localhost:3000
```

<img src="images/network-packet-webpage.png"/>

#### Verify the Frontend

Open a web browser and navigate to:

http://localhost:3000

If the frontend and backend are running and communicating successfully, the browser should display:

```text
SUCCESS: xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
```

The actual GUID will differ from the example above.

This confirms that the React frontend successfully retrieved and displayed the GUID returned by the Express backend.

<img width=800 src="images/success-guid.png"/>

---

### 1.6 Local Application Architecture

The following diagram illustrates the communication between the React frontend and Express backend during local development.

```mermaid
sequenceDiagram
    participant U as User Browser
    participant F as React Frontend (Port 3000)
    participant B as Express Backend (Port 8080)

    U->>F: Open localhost:3000
    F-->>U: Serve React application
    U->>B: HTTP GET request from React
    B-->>U: HTTP 200 - JSON response containing GUID
    Note over U: React displays SUCCESS and GUID
```

The application communication process works as follows:

1. The user accesses the React frontend at `http://localhost:3000`.
2. The React application loads inside the user's browser.
3. The application sends an HTTP GET request to `http://localhost:8080`.
4. The Express backend receives and processes the request.
5. The backend returns a JSON response containing a GUID.
6. The React frontend processes the response.
7. The browser displays the success message and GUID.

---

### 1.7 Troubleshooting

During local development, the following issues may occur:

| Issue | Possible Cause | Resolution |
| --- | --- | --- |
| `node: command not found` | Node.js is not installed or configured in PATH. | Install Node.js and restart the terminal. |
| Node.js compatibility errors | The application uses older React dependencies. | Switch to Node.js 16.20.2 using NVM. |
| `npm ci` fails | Dependency or lockfile mismatch. | Verify that `package-lock.json` exists and matches `package.json`. |
| `Failed to fetch` | The backend is not running or the API URL is incorrect. | Start the backend and verify the frontend configuration. |
| CORS error | The frontend origin does not match the allowed backend origin. | Verify `CORS_ORIGIN` in `backend/config.js`. |
| Port already in use | Another process is using port 3000 or 8080. | Stop the conflicting process and restart the application. |
| `/api/guid` returns an unexpected response locally | The production API route is being used without a local proxy. | Temporarily configure the frontend to use `http://localhost:8080/`. |
| npm reports security vulnerabilities | The application contains legacy dependencies. | Review the vulnerabilities and plan dependency upgrades before production use. |

#### Check Whether a Port Is Already in Use

On Windows, run the following commands:

```bash
netstat -ano | grep ":8080"
netstat -ano | grep ":3000"
```

These commands help identify processes using the required application ports.

---

## Phase 2 — Dockerize the React Frontend and Express Backend

### Objective

Containerize the React frontend and Express backend using Docker to create consistent, portable, and repeatable application environments.

This phase involves creating individual Dockerfiles, building Docker images, running Docker containers locally, and verifying successful communication between the containerized applications.

By the end of this phase, both applications should run inside Docker containers without relying on Node.js or application dependencies installed directly on the host operating system.

---

### 2.1 Prerequisites

Download Docker Desktop

Verify the Docker installation:

```bash
docker --version
docker info
```

The `docker --version` command displays the installed Docker version, while `docker info` verifies that the Docker engine is running and accessible.

---

### 2.2 Understand Docker Containerization

Docker allows applications and their dependencies to be packaged into isolated and portable environments called containers.

| Component | Description |
| --- | --- |
| Dockerfile | A file containing instructions for building a Docker image. |
| Docker Image | A packaged application containing its source code, runtime, and dependencies. |
| Docker Container | A running instance of a Docker image. |
| Docker Engine | The service responsible for building and running containers. |
| Docker Registry | A centralized location for storing and distributing Docker images. |
| Build Context | The directory containing files available during the Docker image build process. |

For this project, two separate Docker images will be created:

| Application | Image Name | Container Port | Host Port |
| --- | --- | --- | --- |
| React Frontend | `challenge-frontend` | 3000 | 3000 |
| Express Backend | `challenge-backend` | 8080 | 8080 |

Separating the frontend and backend into individual containers allows each application to be built, deployed, updated, and scaled independently.

---

### 2.3 Configure Local Application Communication

Before building the Docker images, verify that the applications are configured for local communication.

#### Frontend Configuration

Open the following file:

```text
frontend/src/config.js
```

Verify that the API URL is configured as follows:

```javascript
export const API_URL = 'http://localhost:8080/'
export default API_URL
```

The React application executes inside the user's browser. Therefore, the browser sends API requests to port 8080 on the host computer rather than directly to the backend container's internal network address.

Docker port publishing will forward these requests to the backend container.

#### Backend Configuration

Open the following file:

```text
backend/config.js
```

Verify the following configuration:

```javascript
module.exports = {
    CORS_ORIGIN: 'http://localhost:3000'
}
```

This configuration allows the frontend running on port 3000 to read responses from the backend running on port 8080.

> **Note:** These configurations are intended for local container testing. The completed AWS deployment uses a different frontend API configuration to support Application Load Balancer routing.

---

### 2.4 Create the Backend Dockerfile

Navigate to the `backend` directory and create a file named `Dockerfile`.


Add the following configuration:

```dockerfile
FROM node:16.20.2-bullseye-slim

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY . .

EXPOSE 8080

CMD ["npm", "start"]
```

#### Backend Dockerfile Explanation

The dependency files are copied before the application source code to take advantage of Docker layer caching.

If the application source code changes but the dependency files remain unchanged, Docker can reuse the dependency installation layer during subsequent builds.

The `npm ci --omit=dev` command installs only the dependencies required to run the backend application, excluding development dependencies.

> **Important:** The `npm ci` command requires a valid `package-lock.json` file. If the lockfile is missing, run `npm install` inside the backend directory to generate it before building the image.

---

### 2.5 Create the Frontend Dockerfile

Navigate to the `frontend` directory and create another file named `Dockerfile`.


Add the following configuration:

```dockerfile
FROM node:16.20.2-bullseye-slim

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

EXPOSE 3000

ENV HOST=0.0.0.0

CMD ["npm", "start"]
```

The `HOST=0.0.0.0` environment variable allows the React development server to accept connections from outside the container.

Without the appropriate network binding, an application listening exclusively on its container's loopback interface may not be accessible through Docker's published ports.

---

### 2.6 Create Docker Ignore Files

Create a `.dockerignore` file inside both application directories.

```text
backend/.dockerignore
frontend/.dockerignore
```

Add the following contents to both files:

```text
node_modules
npm-debug.log*
.git
.env
.env.*
Dockerfile
.dockerignore
```

#### Purpose of the `.dockerignore` File

- Reduce the Docker build context size.
- Improve Docker image build performance.
- Prevent unnecessary files from being included in images.
- Reduce the risk of exposing sensitive configuration files.
- Maintain consistent dependency installations.

---

### 2.8 Build the Backend/Frontend Docker Image

Ensure Docker Desktop is running before building the images.

Open Git Bash and navigate to the project's root directory:

```bash
cd ~/Videos/Desktop/CybersecurityWorkshop/"The 1% University"/techchallenge-1/devops-code-challenge1
```

Replace the directory above with the location of your cloned repository if necessary.

Verify the Docker engine is accessible:

```bash
docker info
```

Build the backend Docker image:

```bash
docker build -t challenge-backend ./backend
```

Verify that the image was created:

```bash
docker images challenge-backend
```
Do the same with the challenge-frontend to create the frontend image.

Example output:

```text
REPOSITORY           TAG       IMAGE ID       CREATED
challenge-frontend   latest    <IMAGE_ID>     <TIME>
challenge-backend    latest    <IMAGE_ID>     <TIME>
```

<img src="images/docker-image-pushed.png"/>

---

### 2.10 Run the Backend Docker Container

Start the backend container first because the frontend depends on it.

Run the following command:

```bash
docker run -d --name challenge-backend -p 8080:8080 challenge-backend
```

Verify that the backend container is running:

```bash
docker ps
```

Inspect the backend container logs:

```bash
docker logs challenge-backend
```

#### Test the Backend Container

Open a web browser and navigate to:

http://localhost:8080

Alternatively, send an HTTP request using curl:

```bash
curl -i http://localhost:8080/
```

Expected response:

```http
HTTP/1.1 200 OK
Content-Type: application/json; charset=utf-8
```

<!-- Insert screenshot of the running backend container and HTTP response here. -->

### Run the Frontend Docker Container as well

---

### 2.11 Verify Both Docker Containers

Check the status of both containers:

```bash
docker ps
```

Example output:

```text
CONTAINER ID   IMAGE                STATUS    PORTS                    NAMES
<CONTAINER_ID> challenge-frontend   Up        0.0.0.0:3000->3000/tcp   challenge-frontend
<CONTAINER_ID> challenge-backend    Up        0.0.0.0:8080->8080/tcp   challenge-backend
```

Both containers should have an `Up` status.

If a container is not displayed, inspect all containers, including stopped containers:

```bash
docker ps -a
```

The successful response confirms that:

- The frontend Docker container is running.
- The backend Docker container is running.
- Docker port forwarding is functioning correctly.
- The React application can communicate with the Express backend.
- The backend can return a valid JSON response.
- The frontend can process and display the returned GUID.

<img src="images/docker-containers.png"/>

---

### 2.12 Containerized Application Architecture

The following diagram illustrates the application architecture after Docker containerization.

```mermaid
flowchart TD
    U["User Browser"]

    subgraph HOST["Host Computer - Windows"]
        P1["Published Port 3000"]
        P2["Published Port 8080"]

        subgraph DOCKER["Docker Environment"]
            F["React Frontend Container"]
            B["Express Backend Container"]
        end

        P1 --> F
        P2 --> B
    end

    U -->|"Load React Application"| P1
    F -->|"Serve React Application"| U
    U -->|"HTTP GET Request"| P2
    B -->|"JSON Response with GUID"| U
```

The application communication process works as follows:

1. The user opens `http://localhost:3000` in a web browser.
2. Docker forwards the request to port 3000 inside the frontend container.
3. The frontend container serves the React application.
4. The React application executes inside the user's browser.
5. React sends an HTTP GET request to `http://localhost:8080`.
6. Docker forwards the request to port 8080 inside the backend container.
7. The Express backend processes the request.
8. The backend returns a JSON response containing a GUID.
9. React processes the response and displays the success message.

Because the React application executes inside the browser, direct container-to-container networking is not required for this local testing configuration.

Both containers can communicate with the browser through their published host ports.

---

### 2.13 Docker Container Management

The following commands can be used to manage and troubleshoot the application's Docker containers.

| Command | Description |
| --- | --- |
| `docker images` | Lists locally available Docker images. |
| `docker ps` | Lists running Docker containers. |
| `docker ps -a` | Lists all containers, including stopped containers. |
| `docker logs challenge-backend` | Displays backend container logs. |
| `docker logs challenge-frontend` | Displays frontend container logs. |
| `docker inspect challenge-backend` | Displays detailed backend container configuration. |
| `docker stats` | Displays live container resource utilization. |
| `docker stop challenge-backend` | Stops the backend container. |
| `docker start challenge-backend` | Starts an existing stopped backend container. |
| `docker restart challenge-backend` | Restarts the backend container. |

#### Monitor Container Logs in Real Time

To continuously monitor the backend logs:

```bash
docker logs -f challenge-backend
```

To continuously monitor the frontend logs:

```bash
docker logs -f challenge-frontend
```

Press `Ctrl + C` to exit the log-monitoring session without stopping the container.

#### Monitor Container Resource Utilization

Run:

```bash
docker stats
```

### 2.14 Rebuild Containers After Application Changes

If application source code or Dockerfile configurations are modified, rebuild the corresponding Docker image.

---

## Phase 3 — Prepare AWS and Create Amazon ECR Repositories

### Objective

Configure AWS CLI authentication and create two private Amazon Elastic Container Registry (ECR) repositories to store the frontend and backend Docker images.

### 3.1 Verify AWS CLI Installation

Ensure [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) is installed.

```bash
aws --version
```

### 3.2 Configure and Verify AWS Credentials

Configure the AWS CLI with authorized IAM credentials:

```bash
aws configure
```

Verify the authenticated AWS identity:

```bash
aws sts get-caller-identity
```

### 3.3 Configure IAM Permissions

The AWS identity requires the following IAM permissions to create ECR repositories, authenticate Docker, and upload images:

| Permission | Purpose |
| --- | --- |
| `ecr:CreateRepository` | Create ECR repositories |
| `ecr:DescribeRepositories` | Verify repository details |
| `ecr:GetAuthorizationToken` | Authenticate Docker to ECR |
| `ecr:BatchCheckLayerAvailability` | Check existing image layers |
| `ecr:InitiateLayerUpload` | Initiate image layer uploads |
| `ecr:UploadLayerPart` | Upload image layers |
| `ecr:CompleteLayerUpload` | Complete image layer uploads |
| `ecr:PutImage` | Register Docker images |

During this project, an `AccessDeniedException` occurred because the IAM user lacked `ecr:CreateRepository` permissions.

This was resolved by creating and attaching a custom IAM policy named `ECR-okomolafe-admin-policy` containing the required ECR permissions.

Follow the principle of least privilege by restricting repository-level permissions to the required repositories. The `ecr:GetAuthorizationToken` action requires a wildcard resource (`*`).

<img src="images/iam-policy.png"/>

### 3.5 Create the Frontend ECR Repository

```bash
aws ecr create-repository \
  --repository-name challenge-frontend \
  --region us-east-1 \
  --image-scanning-configuration scanOnPush=true
```

Example repository URI:

```text
123456789012.dkr.ecr.us-east-1.amazonaws.com/challenge-frontend
```

### 3.6 Create the Backend ECR Repository

```bash
aws ecr create-repository \
  --repository-name challenge-backend \
  --region us-east-1 \
  --image-scanning-configuration scanOnPush=true
```

Example repository URI:

```text
123456789012.dkr.ecr.us-east-1.amazonaws.com/challenge-backend
```

Both repositories are private. The `scanOnPush=true` configuration requests basic vulnerability scanning when images are uploaded, subject to the registry-level scanning configuration.

### 3.7 Verify ECR Repositories

```bash
aws ecr describe-repositories \
  --repository-names challenge-frontend challenge-backend \
  --region us-east-1 \
  --query "repositories[].{Name:repositoryName,URI:repositoryUri}" \
  --output table
```

The following repositories should be available:

| Repository | Purpose |
| --- | --- |
| `challenge-frontend` | Stores the React Docker image |
| `challenge-backend` | Stores the Express Docker image |

The repositories can also be verified through the [Amazon ECR Console](https://us-east-1.console.aws.amazon.com/ecr/private-registry/repositories?region=us-east-1).

<img src="images/amazon-ecr.png"/>
<img src="images/ecr-repository-tables.png"/>

### Phase 3 Results

- Successfully configured and verified AWS CLI authentication.
- Configured the AWS region to `us-east-1`.
- Resolved IAM permission issues using a custom IAM policy.
- Created and verified two private ECR repositories.

The repositories are now ready to receive the Docker images created in Phase 2.

---

## Phase 4 — Provision AWS Infrastructure Using Terraform

### Objective

Use Terraform and Infrastructure as Code (IaC) to provision the AWS infrastructure required to deploy the containerized React frontend and Express backend on Amazon ECS Fargate.

### 4.1 Infrastructure Components

| AWS Resource | Purpose |
| --- | --- |
| VPC | Provides an isolated network environment. |
| Subnets | Organize resources within the VPC. |
| Security Groups | Control inbound and outbound network traffic. |
| Application Load Balancer (ALB) | Routes incoming HTTP requests to the appropriate application. |
| ECS Cluster | Manages the containerized applications. |
| ECS Task Definitions | Define container images, ports, CPU, and memory requirements. |
| ECS Services | Maintain the desired number of running tasks. |
| ECS Task Execution Role | Allows ECS to pull images from ECR and publish logs. |
| Amazon CloudWatch | Provides application logging and monitoring. |
| Application Auto Scaling | Adjusts the number of running ECS tasks based on demand. |


### 4.3 Organize Terraform Configuration Files

From the project root, create the Terraform directory:

```bash
mkdir -p terraform
cd terraform
```

The intended Terraform configuration structure is:

```text
terraform/
├── providers.tf
├── variables.tf
├── main.tf
├── networking.tf
├── security.tf
├── alb.tf
├── ecs.tf
├── autoscaling.tf
└── outputs.tf
```

| File | Purpose |
| --- | --- |
| `providers.tf` | Configures the AWS provider and region. |
| `variables.tf` | Defines reusable infrastructure variables. |
| `main.tf` | Defines shared infrastructure configurations. |
| `networking.tf` | Configures the VPC, subnets, and routing. |
| `security.tf` | Defines security groups and network access rules. |
| `alb.tf` | Configures the load balancer, listeners, and target groups. |
| `ecs.tf` | Defines the ECS cluster, task definitions, and services. |
| `autoscaling.tf` | Configures ECS service scaling policies. |
| `outputs.tf` | Displays infrastructure information, including the application URL. |

### 4.4 Infrastructure Architecture

The planned deployment uses a single Application Load Balancer with path-based routing to direct requests to the appropriate ECS service.

```mermaid
flowchart TD
    U[User Browser] --> ALB[Application Load Balancer]

    ALB -->|Default Route| FT[Frontend Target Group]
    ALB -->|/api/*| BT[Backend Target Group]

    subgraph ECS["Amazon ECS Fargate Cluster"]
        FT --> F[React Frontend - Port 3000]
        BT --> B[Express Backend - Port 8080]
    end

    ECR[Amazon ECR] -.->|Frontend Image| F
    ECR -.->|Backend Image| B

    F --> CW[Amazon CloudWatch]
    B --> CW

    AS[Application Auto Scaling] -.-> F
    AS -.-> B
```

The frontend and backend container images are retrieved from their respective private Amazon ECR repositories.

<img src="images/terraform-apply.png"/>
<img src="images/vpc-network.png"/>
<img src="images/ecs-cluster.png"/>

### 4.7 Resource Cleanup

When the infrastructure is no longer required, review and remove the Terraform-managed AWS resources:

```bash
terraform plan -destroy
terraform destroy
```

> ECS Fargate, Application Load Balancers, CloudWatch, and other AWS resources may incur charges. Verify that unnecessary resources have been removed after completing the challenge.

---

## Phase 5 — Deploy Jenkins on AWS EC2

### Objective

Deploy Jenkins on an Ubuntu EC2 instance to automate Docker image builds, image uploads to Amazon ECR, and application deployments to Amazon ECS Fargate.

### 5.1 CI/CD Architecture

```mermaid
flowchart LR
    A[GitHub] --> B[Jenkins on EC2]
    B --> C[Amazon ECR]
    C --> D[Amazon ECS Fargate]
    E[Application Load Balancer] --> D
    F[User Browser] --> E
```

### 5.2 Launch an EC2 Instance

Navigate to the [AWS EC2 Console](https://us-east-1.console.aws.amazon.com/ec2/home?region=us-east-1) and select **Launch instance**.

Configure the instance as follows:

| Configuration | Value |
| --- | --- |
| Name | `devops-challenge-jenkins` |
| AMI | Ubuntu Server 24.04 LTS |
| Architecture | 64-bit x86 |
| Instance Type | `t3.medium` |
| Key Pair | Existing SSH key pair |
| VPC | `devops-challenge-vpc` |
| Subnet | `devops-public-subnet-1` |
| Auto-assign Public IP | Enabled |
| Storage | 30 GiB gp3 |

The `t3.medium` instance provides 2 vCPUs and 4 GiB of RAM to accommodate Jenkins and Docker image builds.

### 5.3 Configure the Security Group

| Type | Port | Source |
| --- | --- | --- |
| SSH | 22 | My IP |
| Custom TCP | 8080 | My IP |


### 5.5 Install Java 21

```bash
sudo apt update && sudo apt upgrade -y
```

Jenkins requires Java to operate.

```bash
sudo apt install -y fontconfig openjdk-21-jre
```

Verify the installation:

```bash
java -version
```

### 5.6 Install Jenkins

Download the Jenkins package signing key and add the Jenkins LTS package repository:

Install Jenkins:

```bash
sudo apt update
sudo apt install -y jenkins
```

### 5.7 Start and Verify Jenkins

Enable Jenkins to start automatically when the EC2 instance boots:

```bash
sudo systemctl enable --now jenkins
```

```bash
echo "http://$(curl -s https://checkip.amazonaws.com):8080/"
```

Verify the service status:

```bash
sudo systemctl status jenkins --no-pager
```

### 5.8 Access the Jenkins Dashboard

Retrieve the initial Jenkins administrator password from the EC2 instance:

```bash
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
```

Enter the password into the Jenkins setup screen.

### 5.9 Complete Jenkins Configuration

1. Select **Install suggested plugins**.
2. Wait for the plugin installation to complete.
3. Create an administrator account.
4. Complete the instance configuration.
5. Select **Start using Jenkins**.

Verify that the Jenkins dashboard is accessible.

<!-- Insert screenshot of the Jenkins dashboard here. -->

### 5.10 Connect Jenkins to GitHub

Configure Jenkins to securely retrieve source code from the GitHub repository using a fine-grained Personal Access Token (PAT).

Navigate to [GitHub Personal Access Tokens](https://github.com/settings/personal-access-tokens/new).

### 5.11 Store GitHub Credentials in Jenkins

Navigate to:

**Manage Jenkins → Credentials → System → Global credentials (unrestricted) → Add Credentials**

Configure GitHub Authentication in the Jenkins Pipeline

When configuring the Jenkins Pipeline job, specify:

Jenkins uses the GitHub PAT to authenticate and retrieve the repository's source code.

AWS authentication is handled separately through the IAM role attached to the Jenkins EC2 instance, allowing the pipeline to interact with Amazon ECR and ECS without hardcoded AWS credentials.

On your local computer, open Git Bash and navigate to your project directory and run.

```bash
touch Jenkinsfile
```

### 5.12 Create an IAM Policy for Jenkins

Create a custom IAM policy to allow Jenkins to interact with Amazon ECR and ECS without storing permanent AWS access keys.

Navigate to **AWS IAM → Policies → Create policy → JSON**.

Configure the following permissions:

| Permission Category | IAM Actions | Resource Scope |
| --- | --- | --- |
| ECR Authentication | `ecr:GetAuthorizationToken` | All resources (`*`) |
| ECR Image Management | `ecr:BatchCheckLayerAvailability`, `ecr:GetDownloadUrlForLayer`, `ecr:BatchGetImage`, `ecr:InitiateLayerUpload`, `ecr:UploadLayerPart`, `ecr:CompleteLayerUpload`, `ecr:PutImage`, `ecr:DescribeImages` | Frontend and backend ECR repositories |
| ECS Deployment | `ecs:UpdateService`, `ecs:DescribeServices` | Frontend and backend ECS services |

Save the policy as:

`devops-challenge-jenkins-policy`

Restrict resource-specific permissions to the project's ECR repositories and ECS services following the principle of least privilege.

### 5.13 Create an IAM Role for Jenkins

Navigate to **AWS IAM → Roles → Create role**.

Configure the following:

| Configuration | Value |
| --- | --- |
| Trusted Entity Type | AWS Service |
| Use Case | EC2 |
| Permissions Policy | `devops-challenge-jenkins-policy` |
| Role Name | `devops-challenge-jenkins-role` |

Click **Create role**.

### 5.14 Attach the IAM Role to EC2

1. Navigate to the EC2 console.
2. Select `devops-challenge-jenkins`.
3. Select **Actions → Security → Modify IAM role**.
4. Select `devops-challenge-jenkins-role`.
5. Click **Update IAM role**.

AWS automatically provides and rotates temporary credentials for the EC2 instance. No instance restart or permanent AWS access keys are required.

```mermaid id="t92n4a"
flowchart LR
    A[Jenkins EC2] --> B[IAM Role]
    B --> C[IAM Policy]
    C --> D[Amazon ECR]
    C --> E[Amazon ECS]
```

### 5.15 Verify Jenkins AWS Permissions

From the Jenkins EC2 terminal, verify the assumed IAM role:

```bash id="vj7n1s"
sudo -u jenkins aws sts get-caller-identity
```

Confirm that the returned ARN contains:

`assumed-role/devops-challenge-jenkins-role`

Verify ECR access:

```bash 
sudo -u jenkins aws ecr describe-images \
  --repository-name challenge-frontend \
  --region us-east-1 \
  --output table
```

Verify ECS access:

```bash
sudo -u jenkins aws ecs describe-services \
  --cluster devops-challenge-cluster \
  --services challenge-frontend-service challenge-backend-service \
  --region us-east-1 \
  --output table
```

<img src="images/amazonEC2ContainerRegistryPowerUser.png"/>

---

## Phase 6 — Implement the Jenkins CI/CD Pipeline

### Objective

Automate Docker image builds, Amazon ECR image uploads, and ECS Fargate deployments using Jenkins.

### 6.1 CI/CD Architecture

```mermaid
flowchart LR
    A[GitHub] --> B[Jenkins]
    B --> C[Docker Build]
    C --> D[Amazon ECR]
    D --> E[ECS Fargate]
    E --> F[Deployment Verification]
```

### 6.2 Prerequisites

- Jenkins running on EC2.
- Docker, Git, AWS CLI, and curl installed.
- Jenkins user granted Docker access.
- EC2 IAM role configured with ECR and ECS permissions.
- Frontend and backend ECS services running.

### 6.3 Create the Jenkinsfile

Create a [Jenkinsfile](./Jenkinsfile) in the project's root directory.

The pipeline consists of six stages:

| Stage | Purpose |
| --- | --- |
| Checkout Code | Retrieve source code from GitHub. |
| Build Docker Images | Build frontend and backend images. |
| Authenticate with ECR | Authenticate using the EC2 IAM role. |
| Push Images to ECR | Tag and upload Docker images. |
| Deploy to ECS | Force new deployments of both ECS services. |
| Verify Deployment | Confirm ECS stability and application availability through the ALB. |

Update the AWS account ID and ALB URL in the Jenkinsfile to match your environment.

### 6.4 Connect Jenkins to GitHub

Create a fine-grained [GitHub Personal Access Token](https://github.com/settings/personal-access-tokens/new) with the following configuration:

- Token name: `jenkins-devops-challenge-token`
- Expiration: 30 days
- Repository access: Selected challenge repository
- Contents permission: Read-only

Navigate to **Manage Jenkins → Credentials → System → Global credentials → Add Credentials**.

| Setting | Value |
| --- | --- |
| Kind | Username with password |
| Scope | Global |
| Username | GitHub username |
| Password | GitHub PAT |
| ID | `github-credentials` |

GitHub authentication uses the PAT, while AWS authentication uses the EC2 IAM role. Neither credential is hardcoded into the Jenkinsfile.

### 6.5 Push the Jenkinsfile to GitHub

```bash
git add Jenkinsfile
git commit -m "Implement Jenkins CI/CD pipeline for ECS deployment"
git push origin main
```

### 6.6 Create the Jenkins Pipeline Job

Navigate to **Jenkins Dashboard → New Item → Pipeline**.

Configure the following:

| Setting | Value |
| --- | --- |
| Item Name | `devops-challenge-pipeline` |
| Definition | Pipeline script from SCM |
| SCM | Git |
| Repository URL | GitHub challenge repository URL |
| Credentials | `github-credentials` |
| Branch Specifier | `*/main` |
| Script Path | `Jenkinsfile` |

Click **Save**.

### 6.7 Execute and Verify the Pipeline

Click **Build Now** and monitor the pipeline execution.

Verify that:

- All six pipeline stages complete successfully.
- Updated Docker images are available in ECR.
- Both ECS services reach a stable state.
- The application displays a GUID through the ALB URL.

<img src="images/jenkins-pipeline.png"/>

How the pipeline should turn out if done successfully

```txt
...
[Pipeline] echo
Application deployment successful!
[Pipeline] }
[Pipeline] // stage
[Pipeline] }
[Pipeline] // timeout
[Pipeline] }
[Pipeline] // withEnv
[Pipeline] }
[Pipeline] // node
[Pipeline] End of Pipeline
Finished: SUCCESS
```


### 6.8 Limitations and Future Improvements

- Replace mutable `latest` image tags with Git commit SHA tags.
- Implement automated application testing and vulnerability scanning.
- Configure GitHub webhooks for automatic pipeline execution.
- Implement image digest verification and HTTPS.

### Phase 6 Results

Successfully implemented a repeatable CI/CD pipeline that automates application builds, container image distribution, ECS deployments, and application availability verification.

---

## Phase 7 — Test and Validate Automated Deployment

### Objective

Verify the live application and demonstrate automated CI/CD deployment without manually triggering the Jenkins pipeline.

### 7.1 Verify the Live Application

Access the application through the Application Load Balancer:

- Frontend: `http://<ALB_DNS_NAME>/`
- Backend API: `http://<ALB_DNS_NAME>/api/guid`

Verify that the frontend successfully retrieves and displays a GUID from the Express backend.

<!-- Insert screenshot of the live application here. -->

### 7.2 Configure Automatic GitHub Triggers

SCM polling was selected instead of GitHub webhooks to automate deployments without exposing Jenkins to additional inbound internet traffic.

Navigate to:

**Jenkins Dashboard → devops-challenge-pipeline → Configure → Build Triggers**

Enable **Poll SCM** and enter the following schedule:

```text
* * * * *
```

Click **Save**.

Jenkins checks GitHub every minute and automatically triggers the pipeline when it detects relevant source code changes.

### 7.3 Modify the Application

Update [frontend/src/App.js](./frontend/src/App.js) to display `SUCCESS:` alongside the GUID only when the backend request succeeds.

Commit and push the changes:

```bash
git add frontend/src/App.js
git commit -m "Update frontend to display SUCCESS with GUID"
git push origin main
```

Do not manually trigger the Jenkins pipeline.

### 7.4 Verify Automated Deployment

```mermaid
flowchart LR
    A[Git Push] --> B[Jenkins Poll SCM]
    B --> C[Docker Build]
    C --> D[Amazon ECR]
    D --> E[ECS Fargate]
    E --> F[Updated Website]
```

Confirm the following:

- Jenkins automatically detects the GitHub commit.
- Both Docker images are rebuilt and uploaded to ECR.
- ECS replaces the existing containers.
- The Jenkins pipeline completes successfully.
- The live website displays `SUCCESS:` followed by a GUID.

---

## Phase 8 — Test ECS Autoscaling

### Objective

Validate the Terraform-configured ECS autoscaling policies by generating controlled HTTP traffic and monitoring automatic task scaling.

### 8.1 Autoscaling Configuration

Both frontend and backend ECS services were configured with the following target tracking policies:

| Configuration | Value |
| --- | --- |
| Minimum Tasks | 1 |
| Maximum Tasks | 3 |
| Target CPU Utilization | 60% |
| Scale-out Cooldown | 60 seconds |
| Scale-in Cooldown | 60 seconds |
| Scaling Policy | Target Tracking |
| Metric | `ECSServiceAverageCPUUtilization` |

### 8.2 Autoscaling Architecture

```mermaid
flowchart LR
    A[Load Testing Tool] --> B[Application Load Balancer]
    B --> C[ECS Fargate Backend]
    C --> D[CloudWatch CPU Metrics]
    D --> E[Application Auto Scaling]
    E --> F[Adjust ECS Task Capacity]
```

### 8.3 Verify Autoscaling Configuration

Verify that both ECS services are registered with AWS Application Auto Scaling:

```bash
aws application-autoscaling describe-scalable-targets \
  --service-namespace ecs \
  --region us-east-1 \
  --query 'ScalableTargets[].{Service:ResourceId,Min:MinCapacity,Max:MaxCapacity}' \
  --output table
```

Verify the scaling policies:

```bash
aws application-autoscaling describe-scaling-policies \
  --service-namespace ecs \
  --region us-east-1 \
  --query 'ScalingPolicies[].{Policy:PolicyName,Type:PolicyType,Target:TargetTrackingScalingPolicyConfiguration.TargetValue}' \
  --output table
```

Confirm that both services have a minimum capacity of 1, maximum capacity of 3, and a CPU utilization target of 60%.

<!-- Insert screenshot of autoscaling configuration here. -->

Load testing and additional ECS Fargate tasks may temporarily increase AWS costs. Sustained traffic may be necessary because the backend application is lightweight.


### 8.4 Install ApacheBench

SSH into the Jenkins EC2 instance and install ApacheBench:

```bash
sudo apt update
sudo apt install apache2-utils -y
ab -V
```

ApacheBench was used to generate controlled HTTP traffic against the backend application.

### 8.5 Perform Load Testing

Conduct an initial performance baseline test:

```bash
ab -n 1000 -c 10 http://<ALB_DNS_NAME>/api/guid
```

Perform a sustained three-minute load test to trigger CPU-based autoscaling:

```bash
ab -t 180 -n 1000000 -c 20 -k http://<ALB_DNS_NAME>/api/guid
```

#### Load Testing Results

| Metric | Initial Test | Sustained Test |
| --- | --- | --- |
| Completed Requests | 1,000 | 143,773 |
| Concurrent Requests | 10 | 20 |
| Duration | 2.22 seconds | 180.07 seconds |
| Requests per Second | 451.17 | 798.45 |
| Average Response Time | 22.17 ms | 25.05 ms |
| Failed Requests | 0 | 0 |

### 8.6 Monitor CPU Utilization

Navigate to:

**Amazon ECS → Clusters → devops-challenge-cluster → challenge-backend-service → Health and metrics**

Monitor CPU utilization during the sustained load test.

The backend reached a maximum CPU utilization of approximately 99.84%, and the target tracking policy triggered automatic scale-out.

<img src="images/ecs-health-metrics.png"/>

### 8.7 Verify Automatic Scale-Out and Scale-In

After completing the load test, allow the application to remain idle for approximately 15–20 minutes.

Verify scaling activities:

```bash
aws application-autoscaling describe-scaling-activities \
  --service-namespace ecs \
  --resource-id service/devops-challenge-cluster/challenge-backend-service \
  --region us-east-1 \
  --query 'ScalingActivities[].{Description:Description,Status:StatusCode,Time:StartTime}' \
  --output table
```

#### Autoscaling Results

| Scaling Event | Task Count | Time (EST) | Status |
| --- | --- | --- | --- |
| Scale-out | 1 → 2 | 5:44 PM | Successful |
| Scale-in | 2 → 1 | 5:59 PM | Successful |

```mermaid
flowchart LR
    A[1 Task: Normal Demand] --> B[2 Tasks: Increased Demand]
    B --> C[1 Task: Reduced Demand]
```

<img src="images/ecs-event-scaledown.png"/>
<img src="images/ecs-tasks.png"/>
<img src="images/ecs-task-logs.png"/>

### Phase 8 Results

- Processed 143,773 HTTP requests during sustained load testing.
- Achieved 798.45 requests per second with zero reported failed requests.
- Successfully verified automatic backend scale-out and scale-in.
- Demonstrated horizontal scalability and cloud elasticity without manual intervention.

Both ECS services have autoscaling configured. However, only the backend was independently load-tested, reaching two of the three permitted tasks.

**Phase Status:** Completed

---

## Project Results

Successfully implemented an end-to-end DevOps solution using AWS, Docker, Terraform, and Jenkins.

| Achievement | Result |
| --- | --- |
| Containerization | 2 Dockerized applications |
| Container Registry | 2 private Amazon ECR repositories |
| Infrastructure as Code | AWS infrastructure provisioned using Terraform |
| Container Orchestration | 2 ECS Fargate services |
| CI/CD Pipeline | 6 automated pipeline stages |
| Automated Deployment | GitHub SCM polling every minute |
| Load Balancing | Path-based routing through an ALB |
| HTTP Requests Processed | 143,773 during sustained load testing |
| Throughput | 798.45 requests per second |
| Average Response Time | 25.05 ms |
| Reported Failed Requests | 0 |
| Backend Scale-out | 1 → 2 tasks |
| Backend Scale-in | 2 → 1 task |
| Technical Phases Completed | 8/8 |

The project demonstrated automated application deployment, infrastructure repeatability, horizontal scalability, cloud elasticity, and secure credential management.

## Resource Cleanup

To prevent unnecessary AWS charges, remove the provisioned infrastructure when the environment is no longer needed.

### Destroy Terraform Infrastructure

First, terminate the manually provisioned Jenkins EC2 instance and remove its security group if they depend on the Terraform-managed VPC.

Navigate to the Terraform directory:

```bash
cd terraform
terraform plan -destroy
terraform destroy
```

Review the destruction plan before confirming.

### Remove Manually Provisioned Resources

Verify that the following resources have been deleted if they are no longer required:

## Lessons Learned

| Technology | Technical Knowledge Gained |
| --- | --- |
| Docker | Containerizing frontend and backend applications using Dockerfiles. |
| Amazon ECR | Managing private container repositories and image distribution. |
| Amazon ECS Fargate | Deploying and managing containers without provisioning underlying servers. |
| Terraform | Provisioning repeatable AWS infrastructure using Infrastructure as Code. |
| AWS Networking | Configuring VPCs, subnets, security groups, and load balancers. |
| Jenkins | Implementing automated CI/CD pipelines from source code to deployment. |
| AWS IAM | Implementing role-based authentication and least-privilege access. |
| GitHub | Managing source code, repository authentication, and automated build triggers. |
| Amazon CloudWatch | Monitoring application performance and resource utilization. |
| ECS Autoscaling | Dynamically adjusting container capacity based on CPU utilization. |
| ApacheBench | Conducting load testing and analyzing throughput, latency, and request failures. |

This project strengthened my practical understanding of cloud engineering, DevOps automation, infrastructure security, and scalable application deployment on AWS.

