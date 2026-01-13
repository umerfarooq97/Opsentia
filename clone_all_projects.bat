@echo off
echo ========================================
echo Cloning 20 Projects to Your Computer
echo ========================================
echo.

REM Create directory for projects
mkdir "C:\Users\umer\Desktop\opsentia_projects" 2>nul
cd /d "C:\Users\umer\Desktop\opsentia_projects"

echo [1/20] Cloning autoscaler...
git clone https://github.com/kubernetes/autoscaler --depth 1

echo [2/20] Cloning argo-cd...
git clone https://github.com/argoproj/argo-cd --depth 1

echo [3/20] Cloning terraform...
git clone https://github.com/hashicorp/terraform --depth 1

echo [4/20] Cloning prometheus...
git clone https://github.com/prometheus/prometheus --depth 1

echo [5/20] Cloning trivy...
git clone https://github.com/aquasecurity/trivy --depth 1

echo [6/20] Cloning BotBuilder-Samples...
git clone https://github.com/microsoft/BotBuilder-Samples --depth 1

echo [7/20] Cloning scikit-learn...
git clone https://github.com/scikit-learn/scikit-learn --depth 1

echo [8/20] Cloning yolov5...
git clone https://github.com/ultralytics/yolov5 --depth 1

echo [9/20] Cloning spaCy...
git clone https://github.com/explosion/spaCy --depth 1

echo [10/20] Cloning recommenders...
git clone https://github.com/tensorflow/recommenders --depth 1

echo [11/20] Cloning commerce...
git clone https://github.com/vercel/commerce --depth 1

echo [12/20] Cloning taiga...
git clone https://github.com/taiga-family/taiga --depth 1

echo [13/20] Cloning openemr...
git clone https://github.com/openemr/openemr --depth 1

echo [14/20] Cloning moodle...
git clone https://github.com/moodle/moodle --depth 1

echo [15/20] Cloning pro-sidebar-template...
git clone https://github.com/azouaoui-med/pro-sidebar-template --depth 1

echo [16/20] Cloning migrate-to-containers...
git clone https://github.com/GoogleCloudPlatform/migrate-to-containers --depth 1

echo [17/20] Cloning serverless...
git clone https://github.com/serverless/serverless --depth 1

echo [18/20] Cloning cloud-custodian...
git clone https://github.com/cloud-custodian/cloud-custodian --depth 1

echo [19/20] Cloning aws-backup-automation...
git clone https://github.com/aws-samples/aws-backup-automation --depth 1

echo [20/20] Cloning prowler...
git clone https://github.com/prowler-cloud/prowler --depth 1

echo.
echo ========================================
echo All projects cloned successfully!
echo ========================================
echo Location: C:\Users\umer\Desktop\opsentia_projects
echo.
echo Next: Fork these repos on GitHub or manually create repos
echo and push using GitHub Desktop
echo.
pause
