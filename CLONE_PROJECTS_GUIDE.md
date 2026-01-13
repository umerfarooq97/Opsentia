# 🔄 Clone Projects & Update GitHub Links Guide

## Overview
This guide will help you clone all 20 Opsentia projects to your own GitHub account and update the project links in the configuration file.

---

## 📋 Prerequisites

1. **GitHub Account** - Make sure you have a GitHub account
2. **Git Installed** - Ensure Git is installed on your system
3. **GitHub Username** - Know your GitHub username (e.g., `umer-farooq`)

---

## 🚀 Step-by-Step Process

### Step 1: Fork/Clone Projects on GitHub

For each of the 20 projects, you need to either:
- **Option A**: Fork the repository (recommended - keeps update history)
- **Option B**: Clone and push to a new repository

#### Option A: Fork Repositories (Recommended)

1. Visit each GitHub repository URL
2. Click the "Fork" button in the top right
3. This creates a copy under your account

#### Option B: Clone and Push to New Repo

```bash
# Example for one project
git clone https://github.com/kubernetes/autoscaler
cd autoscaler
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/autoscaler
git push -u origin main
```

---

## 📝 List of All 20 Projects to Clone

### DevOps Projects (5)
1. **Kubernetes Auto-Scaler**
   - Original: https://github.com/kubernetes/autoscaler
   - Fork to: https://github.com/YOUR_USERNAME/autoscaler

2. **CI/CD Pipeline Orchestrator (ArgoCD)**
   - Original: https://github.com/argoproj/argo-cd
   - Fork to: https://github.com/YOUR_USERNAME/argo-cd

3. **Infrastructure as Code (Terraform)**
   - Original: https://github.com/hashicorp/terraform
   - Fork to: https://github.com/YOUR_USERNAME/terraform

4. **Monitoring & Alerting (Prometheus)**
   - Original: https://github.com/prometheus/prometheus
   - Fork to: https://github.com/YOUR_USERNAME/prometheus

5. **Container Security Scanner (Trivy)**
   - Original: https://github.com/aquasecurity/trivy
   - Fork to: https://github.com/YOUR_USERNAME/trivy

### AI/ML Projects (5)
6. **Smart AI Chatbot**
   - Original: https://github.com/microsoft/BotBuilder-Samples
   - Fork to: https://github.com/YOUR_USERNAME/BotBuilder-Samples

7. **Predictive Analytics (Scikit-learn)**
   - Original: https://github.com/scikit-learn/scikit-learn
   - Fork to: https://github.com/YOUR_USERNAME/scikit-learn

8. **Computer Vision (YOLO)**
   - Original: https://github.com/ultralytics/yolov5
   - Fork to: https://github.com/YOUR_USERNAME/yolov5

9. **NLP Document Processor (spaCy)**
   - Original: https://github.com/explosion/spaCy
   - Fork to: https://github.com/YOUR_USERNAME/spaCy

10. **Recommendation Engine**
    - Original: https://github.com/tensorflow/recommenders
    - Fork to: https://github.com/YOUR_USERNAME/recommenders

### Full Stack Web Development Projects (5)
11. **E-Commerce Platform**
    - Original: https://github.com/vercel/commerce
    - Fork to: https://github.com/YOUR_USERNAME/commerce

12. **Project Management System (Taiga)**
    - Original: https://github.com/taiga-family/taiga
    - Fork to: https://github.com/YOUR_USERNAME/taiga

13. **Healthcare Portal (OpenEMR)**
    - Original: https://github.com/openemr/openemr
    - Fork to: https://github.com/YOUR_USERNAME/openemr

14. **Learning Management System (Moodle)**
    - Original: https://github.com/moodle/moodle
    - Fork to: https://github.com/YOUR_USERNAME/moodle

15. **Real Estate Marketplace**
    - Original: https://github.com/azouaoui-med/pro-sidebar-template
    - Fork to: https://github.com/YOUR_USERNAME/pro-sidebar-template

### Cloud Infrastructure Projects (5)
16. **Multi-Cloud Migration Tool**
    - Original: https://github.com/GoogleCloudPlatform/migrate-to-containers
    - Fork to: https://github.com/YOUR_USERNAME/migrate-to-containers

17. **Serverless API Gateway**
    - Original: https://github.com/serverless/serverless
    - Fork to: https://github.com/YOUR_USERNAME/serverless

18. **Cloud Cost Optimizer**
    - Original: https://github.com/cloud-custodian/cloud-custodian
    - Fork to: https://github.com/YOUR_USERNAME/cloud-custodian

19. **Disaster Recovery System**
    - Original: https://github.com/aws-samples/aws-backup-automation
    - Fork to: https://github.com/YOUR_USERNAME/aws-backup-automation

20. **Cloud Security Suite (Prowler)**
    - Original: https://github.com/prowler-cloud/prowler
    - Fork to: https://github.com/YOUR_USERNAME/prowler

---

## 🔧 Step 2: Update config/projects.php

After forking all repositories, update the `github` URLs in `config/projects.php`.

### Find and Replace Method

1. Open `config/projects.php`
2. Replace all GitHub URLs with your username

**Example:**
```php
// Before
'github' => 'https://github.com/kubernetes/autoscaler',

// After (replace YOUR_USERNAME with your actual GitHub username)
'github' => 'https://github.com/YOUR_USERNAME/autoscaler',
```

### Quick Replace Script

You can use this pattern to replace all at once:

**Find:** `https://github.com/`
**Replace with:** `https://github.com/YOUR_USERNAME/`

But be careful to keep the correct repository names!

---

## 📋 Checklist

Use this checklist to track your progress:

### DevOps
- [ ] Forked kubernetes/autoscaler
- [ ] Forked argoproj/argo-cd
- [ ] Forked hashicorp/terraform
- [ ] Forked prometheus/prometheus
- [ ] Forked aquasecurity/trivy

### AI/ML
- [ ] Forked microsoft/BotBuilder-Samples
- [ ] Forked scikit-learn/scikit-learn
- [ ] Forked ultralytics/yolov5
- [ ] Forked explosion/spaCy
- [ ] Forked tensorflow/recommenders

### Full Stack
- [ ] Forked vercel/commerce
- [ ] Forked taiga-family/taiga
- [ ] Forked openemr/openemr
- [ ] Forked moodle/moodle
- [ ] Forked azouaoui-med/pro-sidebar-template

### Cloud
- [ ] Forked GoogleCloudPlatform/migrate-to-containers
- [ ] Forked serverless/serverless
- [ ] Forked cloud-custodian/cloud-custodian
- [ ] Forked aws-samples/aws-backup-automation
- [ ] Forked prowler-cloud/prowler

### Configuration
- [ ] Updated all GitHub URLs in config/projects.php
- [ ] Tested that all links work
- [ ] Verified screenshots still load

---

## 🎯 Quick Fork Script

You can use GitHub CLI to fork all repositories quickly:

```bash
# Install GitHub CLI first: https://cli.github.com/

# Fork all repositories
gh repo fork kubernetes/autoscaler
gh repo fork argoproj/argo-cd
gh repo fork hashicorp/terraform
gh repo fork prometheus/prometheus
gh repo fork aquasecurity/trivy
gh repo fork microsoft/BotBuilder-Samples
gh repo fork scikit-learn/scikit-learn
gh repo fork ultralytics/yolov5
gh repo fork explosion/spaCy
gh repo fork tensorflow/recommenders
gh repo fork vercel/commerce
gh repo fork taiga-family/taiga
gh repo fork openemr/openemr
gh repo fork moodle/moodle
gh repo fork azouaoui-med/pro-sidebar-template
gh repo fork GoogleCloudPlatform/migrate-to-containers
gh repo fork serverless/serverless
gh repo fork cloud-custodian/cloud-custodian
gh repo fork aws-samples/aws-backup-automation
gh repo fork prowler-cloud/prowler
```

---

## ⚠️ Important Notes

1. **Large Repositories**: Some projects (like Moodle, Terraform) are very large. Forking is better than cloning.

2. **License Compliance**: All these projects are open source, but check their licenses before modifying.

3. **Keep Updated**: Forked repositories can be synced with the original to get updates.

4. **Screenshots**: The screenshots will still work even if you fork the repositories, as they point to the original documentation.

---

## 🔄 After Forking

Once you've forked all repositories, I'll help you update the `config/projects.php` file with your GitHub username.

**Just provide your GitHub username and I'll update all the links for you!**

Example:
```
Your GitHub Username: umer-farooq
```

Then I'll update all 20 project links from:
```
https://github.com/original-owner/repo-name
```

To:
```
https://github.com/umer-farooq/repo-name
```

---

## ✅ Summary

1. Fork all 20 repositories to your GitHub account
2. Provide your GitHub username
3. I'll update all project links in config/projects.php
4. Your Opsentia portfolio will show YOUR repositories!

**Ready to proceed? Just let me know your GitHub username!** 🚀
