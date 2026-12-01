# CI/CD Workflow & Command Execution Report

## 1. Pipeline Architecture
```text
Developer Push (GitHub) ──▶ GitHub Webhook / SCM Poll ──▶ Jenkins CI/CD Server
                                                              │
       ┌──────────────────────────────────────────────────────┘
       ▼
[Stage 1: Checkout] ──▶ [Stage 2: Build] ──▶ [Stage 3: Test] ──▶ [Stage 4: Deploy] ──▶ [Post-Build Actions]
```

## 2. Summary of Executed Tasks
1. **Git & Jenkins Installation**: Installed Git and OpenJDK 17 + Jenkins on Ubuntu Linux; configured global `user.name` and `user.email`.
2. **Version Control Workflow**: Initialized local repository, staged/committed files, created `feature/health-endpoint` branch, merged changes into `main`, and pushed to GitHub.
3. **Jenkins CI/CD Pipeline**: Configured Jenkins job linked to GitHub repository with automated SCM polling (`H/5 * * * *`) and webhook triggers.
4. **Declarative Jenkinsfile Stages**:
   - **Checkout**: Clones latest commit from GitHub.
   - **Build**: Creates isolated Python virtual environment and installs dependencies from `app/requirements.txt`.
   - **Test**: Runs automated unit tests using `pytest` to validate endpoints and business logic before deployment.
   - **Deploy**: Executes `scripts/deploy.sh` to package and deploy the verified application build.
5. **Post-Build Actions**: Logs build status (`success`, `failure`, `always`) and cleans workspace artifacts.

## 3. Observations
- Declarative pipelines (`Jenkinsfile`) ensure version-controlled, reproducible builds alongside application code.
- Gating the `Deploy` stage behind automated `pytest` checks prevents broken commits from reaching the deployment target.
