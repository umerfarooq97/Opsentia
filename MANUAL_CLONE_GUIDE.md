# 📥 Manual Guide: Clone All 20 Projects to Your GitHub

## Prerequisites

1. **Git** installed on your system
2. **GitHub CLI (gh)** installed and authenticated
   - Download from: https://cli.github.com/
   - Run: `gh auth login` to authenticate

---

## 🚀 Quick Start (Automated)

### Option 1: Run PowerShell Script (Recommended)

1. Open PowerShell as Administrator
2. Navigate to the Laravel project directory:
   ```powershell
   cd C:\Users\umer\Desktop\it_solutions_laravel
   ```

3. Run the script:
   ```powershell
   .\clone_and_push_projects.ps1
   ```

This will automatically:
- Clone all 20 repositories
- Create new repositories on your GitHub
- Push all code to your account

---

## 📋 Manual Process (If Script Doesn't Work)

If you prefer to do it manually or the script has issues, follow these steps for each project:

### Template Command:
```bash
# 1. Clone the repository
git clone https://github.com/ORIGINAL_OWNER/REPO_NAME
cd REPO_NAME

# 2. Remove original remote
git remote remove origin

# 3. Create new repo on GitHub (using GitHub CLI)
gh repo create umerfarooq97/REPO_NAME --public --source=. --remote=origin

# 4. Push to your GitHub
git push -u origin main
# OR if main doesn't exist:
git push -u origin master

# 5. Go back
cd ..
```

---

## 📝 All 20 Projects - Manual Commands

### DevOps Projects (5)

#### 1. Kubernetes Auto-Scaler
```bash
git clone https://github.com/kubernetes/autoscaler --depth 1
cd autoscaler
git remote remove origin
gh repo create umerfarooq97/autoscaler --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 2. ArgoCD
```bash
git clone https://github.com/argoproj/argo-cd --depth 1
cd argo-cd
git remote remove origin
gh repo create umerfarooq97/argo-cd --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 3. Terraform
```bash
git clone https://github.com/hashicorp/terraform --depth 1
cd terraform
git remote remove origin
gh repo create umerfarooq97/terraform --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 4. Prometheus
```bash
git clone https://github.com/prometheus/prometheus --depth 1
cd prometheus
git remote remove origin
gh repo create umerfarooq97/prometheus --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 5. Trivy
```bash
git clone https://github.com/aquasecurity/trivy --depth 1
cd trivy
git remote remove origin
gh repo create umerfarooq97/trivy --public --source=. --remote=origin
git push -u origin main
cd ..
```

---

### AI/ML Projects (5)

#### 6. BotBuilder-Samples
```bash
git clone https://github.com/microsoft/BotBuilder-Samples --depth 1
cd BotBuilder-Samples
git remote remove origin
gh repo create umerfarooq97/BotBuilder-Samples --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 7. Scikit-learn
```bash
git clone https://github.com/scikit-learn/scikit-learn --depth 1
cd scikit-learn
git remote remove origin
gh repo create umerfarooq97/scikit-learn --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 8. YOLOv5
```bash
git clone https://github.com/ultralytics/yolov5 --depth 1
cd yolov5
git remote remove origin
gh repo create umerfarooq97/yolov5 --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 9. spaCy
```bash
git clone https://github.com/explosion/spaCy --depth 1
cd spaCy
git remote remove origin
gh repo create umerfarooq97/spaCy --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 10. TensorFlow Recommenders
```bash
git clone https://github.com/tensorflow/recommenders --depth 1
cd recommenders
git remote remove origin
gh repo create umerfarooq97/recommenders --public --source=. --remote=origin
git push -u origin main
cd ..
```

---

### Full Stack Projects (5)

#### 11. Vercel Commerce
```bash
git clone https://github.com/vercel/commerce --depth 1
cd commerce
git remote remove origin
gh repo create umerfarooq97/commerce --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 12. Taiga
```bash
git clone https://github.com/taiga-family/taiga --depth 1
cd taiga
git remote remove origin
gh repo create umerfarooq97/taiga --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 13. OpenEMR
```bash
git clone https://github.com/openemr/openemr --depth 1
cd openemr
git remote remove origin
gh repo create umerfarooq97/openemr --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 14. Moodle
```bash
git clone https://github.com/moodle/moodle --depth 1
cd moodle
git remote remove origin
gh repo create umerfarooq97/moodle --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 15. Pro Sidebar Template
```bash
git clone https://github.com/azouaoui-med/pro-sidebar-template --depth 1
cd pro-sidebar-template
git remote remove origin
gh repo create umerfarooq97/pro-sidebar-template --public --source=. --remote=origin
git push -u origin main
cd ..
```

---

### Cloud Infrastructure Projects (5)

#### 16. Migrate to Containers
```bash
git clone https://github.com/GoogleCloudPlatform/migrate-to-containers --depth 1
cd migrate-to-containers
git remote remove origin
gh repo create umerfarooq97/migrate-to-containers --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 17. Serverless Framework
```bash
git clone https://github.com/serverless/serverless --depth 1
cd serverless
git remote remove origin
gh repo create umerfarooq97/serverless --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 18. Cloud Custodian
```bash
git clone https://github.com/cloud-custodian/cloud-custodian --depth 1
cd cloud-custodian
git remote remove origin
gh repo create umerfarooq97/cloud-custodian --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 19. AWS Backup Automation
```bash
git clone https://github.com/aws-samples/aws-backup-automation --depth 1
cd aws-backup-automation
git remote remove origin
gh repo create umerfarooq97/aws-backup-automation --public --source=. --remote=origin
git push -u origin main
cd ..
```

#### 20. Prowler
```bash
git clone https://github.com/prowler-cloud/prowler --depth 1
cd prowler
git remote remove origin
gh repo create umerfarooq97/prowler --public --source=. --remote=origin
git push -u origin main
cd ..
```

---

## ⚠️ Important Notes

1. **Large Repositories**: Some repos (Terraform, Moodle, scikit-learn) are very large. Using `--depth 1` clones only the latest commit to save space.

2. **Branch Names**: Some projects use `main`, others use `master`. The script tries both.

3. **GitHub CLI**: Make sure you're authenticated:
   ```bash
   gh auth login
   ```

4. **Storage Space**: All 20 projects will take approximately 5-10 GB of disk space.

5. **Time**: The entire process will take 30-60 minutes depending on your internet speed.

---

## ✅ Verification

After running the script or manual commands, verify:

1. Visit your GitHub: https://github.com/umerfarooq97
2. You should see all 20 new repositories
3. Each repository should have the complete code

---

## 🎯 What's Next?

Once all repositories are on your GitHub:
1. The Opsentia website is already configured with your GitHub URLs
2. All project links will point to your repositories
3. Screenshot galleries will still work (they use original documentation URLs)

---

## 🆘 Troubleshooting

### Error: "gh: command not found"
Install GitHub CLI: https://cli.github.com/

### Error: "Permission denied"
Run: `gh auth login` and authenticate

### Error: "Repository already exists"
Delete the existing repo on GitHub or skip that project

### Error: "failed to push"
Check if the branch is `main` or `master`:
```bash
git branch -a
git push -u origin master  # if main doesn't work
```

---

**Ready to start? Run the PowerShell script or follow the manual commands above!** 🚀
