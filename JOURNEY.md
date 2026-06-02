**Infrastructure & Code History (The Timeline)**
Here is a full retrospective of the project from Day 1 to where it sits right now. 
**Phase 1: Bare Metal Node.js Setup**
Step 1
Infra Side: Initialized a clean Ubuntu server environment. 
Hand-installed Node.js and dependencies directly onto the host operating system.

Code Side: Deployed a simple, single-page static "default page" to test network connectivity and ensure port 80/8080 routing worked smoothly.

Phase 2: Dockerization Migration
Step 2
Infra Side: Installed Docker Engine. Discarded the manual host-level Node.js running process and containerized the application.

Code Side: Created a Dockerfile. Updated the application page to act as a central "DevOps Tool Navigator Hub," containing direct links to your infrastructure endpoints (like Jenkins and ClearBlade environments).

Phase 3: CI/CD Automation with Jenkins
Step 3
Infra Side: Installed Jenkins via native repositories. 
Solved Ubuntu 24.04 GPG key verification errors manually. 
Configured the jenkins user to run native shell commands. 
Created the automated build job devops-portal-deployer.

Code Side: Wrote an automated bash shell script (deploy.sh) inside the repository.
Handled dynamic environment versions (up to 1.6.0) automatically through parameterized builds.

Phase 4: Multi-Container & DB Integration
Step 4 (Current)
Infra Side: Shifted from loose Docker run statements to orchestration. 
Set up Docker Compose to manage multi-container runtimes. 
Integrated MongoDB Atlas as a persistent cloud database layer.

Code Side: Refactored application logic to maintain a healthy database state connection string, bringing the version stack up to 1.7.0 with new UI components.
