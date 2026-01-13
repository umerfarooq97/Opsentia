# 🚀 Automated Script to Clone and Push All 20 Projects to Your GitHub

# This PowerShell script will:
# 1. Clone each of the 20 original repositories
# 2. Remove the original remote
# 3. Add your GitHub as the new remote
# 4. Push to your GitHub account

# IMPORTANT: Run this script in PowerShell
# Make sure you have Git installed and GitHub CLI (gh) authenticated

# Your GitHub username
$GITHUB_USERNAME = "umerfarooq97"

# Create a directory for all projects
$PROJECTS_DIR = "C:\Users\umer\Desktop\opsentia_projects"
New-Item -ItemType Directory -Force -Path $PROJECTS_DIR
Set-Location $PROJECTS_DIR

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Cloning and Pushing 20 Projects to GitHub" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Array of projects with original URLs and new repo names
$projects = @(
    # DevOps Projects
    @{Original="https://github.com/kubernetes/autoscaler"; NewName="autoscaler"},
    @{Original="https://github.com/argoproj/argo-cd"; NewName="argo-cd"},
    @{Original="https://github.com/hashicorp/terraform"; NewName="terraform"},
    @{Original="https://github.com/prometheus/prometheus"; NewName="prometheus"},
    @{Original="https://github.com/aquasecurity/trivy"; NewName="trivy"},
    
    # AI/ML Projects
    @{Original="https://github.com/microsoft/BotBuilder-Samples"; NewName="BotBuilder-Samples"},
    @{Original="https://github.com/scikit-learn/scikit-learn"; NewName="scikit-learn"},
    @{Original="https://github.com/ultralytics/yolov5"; NewName="yolov5"},
    @{Original="https://github.com/explosion/spaCy"; NewName="spaCy"},
    @{Original="https://github.com/tensorflow/recommenders"; NewName="recommenders"},
    
    # Full Stack Projects
    @{Original="https://github.com/vercel/commerce"; NewName="commerce"},
    @{Original="https://github.com/taiga-family/taiga"; NewName="taiga"},
    @{Original="https://github.com/openemr/openemr"; NewName="openemr"},
    @{Original="https://github.com/moodle/moodle"; NewName="moodle"},
    @{Original="https://github.com/azouaoui-med/pro-sidebar-template"; NewName="pro-sidebar-template"},
    
    # Cloud Projects
    @{Original="https://github.com/GoogleCloudPlatform/migrate-to-containers"; NewName="migrate-to-containers"},
    @{Original="https://github.com/serverless/serverless"; NewName="serverless"},
    @{Original="https://github.com/cloud-custodian/cloud-custodian"; NewName="cloud-custodian"},
    @{Original="https://github.com/aws-samples/aws-backup-automation"; NewName="aws-backup-automation"},
    @{Original="https://github.com/prowler-cloud/prowler"; NewName="prowler"}
)

$counter = 1
$total = $projects.Count

foreach ($project in $projects) {
    Write-Host "[$counter/$total] Processing: $($project.NewName)" -ForegroundColor Yellow
    
    try {
        # Clone the repository
        Write-Host "  → Cloning from $($project.Original)..." -ForegroundColor Gray
        git clone $project.Original $project.NewName --depth 1
        
        # Navigate into the cloned directory
        Set-Location $project.NewName
        
        # Remove original remote
        Write-Host "  → Removing original remote..." -ForegroundColor Gray
        git remote remove origin
        
        # Add your GitHub as new remote
        $newRemote = "https://github.com/$GITHUB_USERNAME/$($project.NewName).git"
        Write-Host "  → Adding new remote: $newRemote" -ForegroundColor Gray
        git remote add origin $newRemote
        
        # Create repository on GitHub (using GitHub CLI)
        Write-Host "  → Creating repository on GitHub..." -ForegroundColor Gray
        gh repo create $GITHUB_USERNAME/$($project.NewName) --public --source=. --remote=origin
        
        # Push to your GitHub
        Write-Host "  → Pushing to your GitHub..." -ForegroundColor Gray
        git push -u origin main 2>$null
        if ($LASTEXITCODE -ne 0) {
            # Try master branch if main doesn't exist
            git push -u origin master
        }
        
        # Go back to projects directory
        Set-Location ..
        
        Write-Host "  ✓ Successfully pushed $($project.NewName)" -ForegroundColor Green
        Write-Host ""
        
    } catch {
        Write-Host "  ✗ Error processing $($project.NewName): $_" -ForegroundColor Red
        Set-Location $PROJECTS_DIR
    }
    
    $counter++
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "✓ All projects processed!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Projects location: $PROJECTS_DIR" -ForegroundColor Yellow
Write-Host "Your GitHub: https://github.com/$GITHUB_USERNAME" -ForegroundColor Yellow
