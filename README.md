# DevOps Challenge 1 — React & Express on AWS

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

> **Note:** This application uses React 17 and react-scripts 4. Node.js 16 was used during this challenge to maintain compatibility with these older dependencies. Node.js 16 is end-of-life and should only be used to reproduce this legacy application in an isolated development environment.

Open Visual Studio Code and launch a Git Bash terminal by navigating to **Terminal → New Terminal**.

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

```bash
cd ~/Videos/Desktop/CybersecurityWorkshop
```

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

CORS (Cross-Origin Resource Sharing) is a browser security mechanism that controls whether a web application can read responses from a different origin.

This configuration allows the React frontend running on port 3000 to read responses from the Express backend running on port 8080.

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

<!-- Insert screenshot of successful backend execution here. -->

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

#### Verify the Frontend

Open a web browser and navigate to:

http://localhost:3000

If the frontend and backend are running and communicating successfully, the browser should display:

```text
SUCCESS: 550e8400-e29b-41d4-a716-446655440000
```

The actual GUID will differ from the example above.

This confirms that the React frontend successfully retrieved and displayed the GUID returned by the Express backend.

<!-- Insert screenshot of successful frontend and backend communication here. -->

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

### 1.7 Application Configuration Files

| File | Purpose |
| --- | --- |
| `frontend/src/config.js` | Defines the backend API endpoint used by React. |
| `frontend/src/App.js` | Sends HTTP requests to the backend and displays the returned GUID. |
| `backend/config.js` | Defines the allowed frontend origin for CORS. |
| `backend/index.js` | Configures the Express server and handles incoming HTTP requests. |
| `package.json` | Defines application dependencies and available npm scripts. |
| `package-lock.json` | Records exact dependency versions for repeatable installations. |

---

### 1.8 Troubleshooting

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

#### Review Dependency Vulnerabilities

From either application directory, run:

```bash
npm audit
```

Review the reported vulnerabilities before considering dependency upgrades.

> Avoid running `npm audit fix --force` without reviewing the proposed changes, as it may introduce breaking dependency updates.

---

### 1.9 Validation Checklist

Before proceeding to Docker containerization, verify that the following requirements have been completed:

- [ ] Git, Node.js, and npm are installed.
- [ ] The compatible Node.js version is active.
- [ ] The GitHub repository has been cloned successfully.
- [ ] The frontend API URL is configured correctly.
- [ ] Backend dependencies are installed successfully.
- [ ] Frontend dependencies are installed successfully.
- [ ] The Express backend is running on port 8080.
- [ ] The React frontend is running on port 3000.
- [ ] The backend returns a valid JSON response containing a GUID.
- [ ] The frontend displays `SUCCESS:` followed by a GUID.
- [ ] Frontend-to-backend communication has been verified.

---

### 1.10 Phase 1 Results

The React frontend and Express backend were successfully deployed and tested in a local development environment.

The Express backend was configured to listen on port 8080, while the React frontend was configured to run on port 3000. Cross-origin communication was enabled through the backend's CORS configuration.

Successful communication was confirmed when the React frontend retrieved a GUID from the Express backend and displayed the expected success message in the browser.

This phase established a functional application baseline before introducing Docker containerization, cloud infrastructure, and automated deployment.

**Phase Status:** Completed

**Next Phase:** Phase 2 — Dockerize the React Frontend and Express Backend.

---
