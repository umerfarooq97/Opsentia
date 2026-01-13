# 🚀 Simple Clone Script (No GitHub CLI Required)
# This script only CLONES the repositories to your local machine
# You'll need to manually create repos on GitHub and push

# Your GitHub username
$GITHUB_USERNAME = "umerfarooq97"

# Create a directory for all projects
$PROJECTS_DIR = "C:\Users\umer\Desktop\opsentia_projects"
New-Item -ItemType Directory -Force -Path $PROJECTS_DIR | Out-Null
Set-Location $PROJECTS_DIR

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Cloning 20 Projects Locally" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Array of projects
$projects = @(
    # DevOps Projects
    @{URL="https://github.com/kubernetes/autoscaler"; Name="autoscaler"}
    @{URL="https://github.com/argoproj/argo-cd"; Name="argo-cd"}
    @{URL="https://github.com/hashicorp/terraform"; Name="terraform"}
    @{URL="https://github.com/prometheus/prometheus"; Name="prometheus"}
    @{URL="https://github.com/aquasecurity/trivy"; Name="trivy"}
    
    # AI/ML Projects
    @{URL="https://github.com/microsoft/BotBuilder-Samples"; Name="BotBuilder-Samples"}
    @{URL="https://github.com/scikit-learn/scikit-learn"; Name="scikit-learn"}
    @{URL="https://github.com/ultralytics/yolov5"; Name="yolov5"}
    @{URL="https://github.com/explosion/spaCy"; Name="spaCy"}
    @{URL="https://github.com/tensorflow/recommenders"; Name="recommenders"}
    
    # Full Stack Projects
    @{URL="https://github.com/vercel/commerce"; Name="commerce"}
    @{URL="https://github.com/taiga-family/taiga"; Name="taiga"}
    @{URL="https://github.com/openemr/openemr"; Name="openemr"}
    @{URL="https://github.com/moodle/moodle"; Name="moodle"}
    @{URL="https://github.com/azouaoui-med/pro-sidebar-template"; Name="pro-sidebar-template"}
    
    # Cloud Projects
    @{URL="https://github.com/GoogleCloudPlatform/migrate-to-containers"; Name="migrate-to-containers"}
    @{URL="https://github.com/serverless/serverless"; Name="serverless"}
    @{URL="https://github.com/cloud-custodian/cloud-custodian"; Name="cloud-custodian"}
    @{URL="https://github.com/aws-samples/aws-backup-automation"; Name="aws-backup-automation"}
    @{URL="https://github.com/prowler-cloud/prowler"; Name="prowler"}
)

$counter = 1
$total = $projects.Count
$successCount = 0
$failCount = 0

foreach ($project in $projects) {
    Write-Host "[$counter/$total] Cloning: $($project.Name)" -ForegroundColor Yellow
    
    try {
        # Clone with depth 1 to save space and time
        $output = git clone $project.URL $project.Name --depth 1 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  ✓ Successfully cloned $($project.Name)" -ForegroundColor Green
            $successCount++
        } else {
            Write-Host "  ✗ Failed to clone $($project.Name)" -ForegroundColor Red
            $failCount++
        }
    }
    catch {
        Write-Host "  ✗ Error: $_" -ForegroundColor Red
        $failCount++
    }
    
    Write-Host ""
    $counter++
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Clone Summary" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "✓ Successful: $successCount" -ForegroundColor Green
Write-Host "✗ Failed: $failCount" -ForegroundColor Red
Write-Host ""
Write-Host "Projects location: $PROJECTS_DIR" -ForegroundColor Yellow
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "1. Go to https://github.com/new to create each repository" -ForegroundColor White
Write-Host "2. For each project, run:" -ForegroundColor White
Write-Host "   cd $PROJECTS_DIR\PROJECT_NAME" -ForegroundColor Gray
Write-Host "   git remote remove origin" -ForegroundColor Gray
Write-Host "   git remote add origin https://github.com/$GITHUB_USERNAME/PROJECT_NAME.git" -ForegroundColor Gray
Write-Host "   git push -u origin main" -ForegroundColor Gray
Write-Host ""
Write-Host "Or use the GitHub Desktop app for easier pushing!" -ForegroundColor Yellow
