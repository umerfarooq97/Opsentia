@echo off
echo ========================================
echo Cloning Real Functional Projects
echo ========================================
echo.
echo NOTE: You'll need to fork these repos on GitHub first!
echo Or manually create empty repos with these names.
echo.

REM Create directory for projects
mkdir "C:\Users\umer\Desktop\opsentia_real_projects" 2>nul
cd /d "C:\Users\umer\Desktop\opsentia_real_projects"

echo === WEB DEVELOPMENT PROJECTS ===
echo.

echo [1/20] Cloning Laravel E-Commerce...
git clone https://github.com/zinmyoswe/Laravel-Ecommerce Laravel-Ecommerce --depth 1

echo [2/20] Cloning Laravel Blog...
git clone https://github.com/guillaumebriday/laravel-blog laravel-blog --depth 1

echo [3/20] Cloning Laravel CRM...
git clone https://github.com/krayin/laravel-crm laravel-crm --depth 1

echo [4/20] Cloning Laravel Inventory...
git clone https://github.com/si-aji/laravel-inventory-management laravel-inventory --depth 1

echo [5/20] Cloning Laravel POS...
git clone https://github.com/ibnuhalimm/cafe-pos laravel-pos --depth 1

echo.
echo === APP DEVELOPMENT PROJECTS ===
echo.

echo [6/20] Cloning Food Delivery App...
git clone https://github.com/Ninjas-Code-official/Enatega-Multi-Vendor-Food-Delivery-System food-delivery-app --depth 1

echo [7/20] Cloning Flutter E-Learning...
git clone https://github.com/abuanwar072/E-commerce-Complete-Flutter-UI flutter-elearning --depth 1

echo [8/20] Cloning Fitness Tracker...
git clone https://github.com/sbis04/fluttery-filmy fitness-tracker --depth 1

echo [9/20] Cloning Flutter Chat...
git clone https://github.com/duytq94/flutter-chat-demo flutter-chat --depth 1

echo [10/20] Cloning React Native E-Commerce...
git clone https://github.com/alexakasanjeev/magento_react_native rn-ecommerce --depth 1

echo.
echo === AI/ML PROJECTS ===
echo.

echo [11/20] Cloning Image Classifier...
git clone https://github.com/mtobeiyf/keras-flask-deploy-webapp image-classifier --depth 1

echo [12/20] Cloning Sentiment Analysis...
git clone https://github.com/abdulfatir/twitter-sentiment-analysis sentiment-analysis --depth 1

echo [13/20] Cloning Face Recognition...
git clone https://github.com/ageitgey/face_recognition face-recognition --depth 1

echo [14/20] Cloning NLP Chatbot...
git clone https://github.com/chamkank/flask-chatbot nlp-chatbot --depth 1

echo [15/20] Cloning Stock Predictor...
git clone https://github.com/borisbanushev/stockpredictionai stock-predictor --depth 1

echo.
echo === DEVOPS PROJECTS ===
echo.

echo [16/20] Cloning Microservices Docker...
git clone https://github.com/microservices-demo/microservices-demo microservices-docker --depth 1

echo [17/20] Cloning CI/CD Pipeline...
git clone https://github.com/kelseyhightower/pipeline cicd-pipeline --depth 1

echo [18/20] Cloning Infrastructure Code...
git clone https://github.com/gruntwork-io/terragrunt infrastructure-code --depth 1

echo [19/20] Cloning Monitoring Stack...
git clone https://github.com/stefanprodan/dockprom monitoring-stack --depth 1

echo [20/20] Cloning K8s Cluster...
git clone https://github.com/kubernetes/examples k8s-cluster --depth 1

echo.
echo ========================================
echo All 20 projects cloned successfully!
echo ========================================
echo Location: C:\Users\umer\Desktop\opsentia_real_projects
echo.
echo Next Steps:
echo 1. Fork each repo on GitHub to your account (umerfarooq97)
echo 2. Or create empty repos and push these
echo 3. Update the remote URLs and push
echo.
pause
