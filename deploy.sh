# Lambda Function Deployment Package
# ITC5205 Assignment 2 - Rabi Adhikari

## How to Deploy Lambda Function

### Method 1: Using AWS Console
1. Go to AWS Lambda Console
2. Click on "yolo-detection-function"
3. In Code source, click "Upload from" -> ".zip file"
4. Upload the lambda_function.zip file
5. Click "Deploy"

### Method 2: Using AWS CLI
Run the deploy.sh script:
    bash deploy.sh

### Lambda Configuration
- Function Name: yolo-detection-function
- Runtime: Python 3.12
- Memory: 512 MB
- Timeout: 5 minutes
- Execution Role: yolo-lambda-role

### API Gateway Configuration
- API Name: yolo-api
- API ID: 0rmxvnem98
- Region: ap-southeast-2
- Stage: prod
- Route: GET /detect
- Invoke URL: https://0rmxvnem98.execute-api.ap-southeast-2.amazonaws.com
