# Lab 1: DevOps Foundations & Continuous Integration

Combined repository covering Ubuntu Git & Jenkins setup, Git version control workflows (branching, merging, GitHub push), declarative Jenkins CI/CD pipeline stages (Build, Test, Deploy), automated deployment triggers, and full command/workflow documentation.

## Project Structure
- `app/`: Sample Python application with unit tests (`pytest`)
- `Jenkinsfile`: Declarative Jenkins CI/CD pipeline (`Build`, `Test`, `Deploy` + post-build actions)
- `scripts/01-install-git-jenkins.sh`: Ubuntu Linux installation & global configuration commands for Git and Jenkins
- `scripts/02-git-version-control.sh`: Repository initialization, staging, committing, branching, merging, and GitHub push workflow
- `scripts/deploy.sh`: Automated deployment script executed by Jenkins in the Deploy stage
- `docs/CICD_Workflow_Report.md`: Comprehensive CI/CD workflow architecture, pipeline stages, command log, and observations report

## Quick Start
```bash
# Run unit tests locally
pip install -r app/requirements.txt
pytest tests/
```
