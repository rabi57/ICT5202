import json
import boto3
import subprocess
import os

# Initialize S3 client
s3_client = boto3.client('s3')

def lambda_handler(event, context):
    """
    AWS Lambda function to perform YOLOv5 object detection on images stored in S3.
    
    Parameters:
        event: API Gateway event containing query parameters:
               - bucket: S3 bucket name
               - key: S3 object key (image filename)
        context: Lambda context object
    
    Returns:
        JSON response with detection results and S3 storage location
    """
    try:
        # Get bucket and image details from event
        bucket_name = event['queryStringParameters']['bucket']
        image_key = event['queryStringParameters']['key']
        
        print(f"Processing image: s3://{bucket_name}/{image_key}")
        
        # Download image from S3 to Lambda's /tmp directory
        download_path = f'/tmp/{os.path.basename(image_key)}'
        s3_client.download_file(bucket_name, image_key, download_path)
        print(f"Image downloaded to: {download_path}")
        
        # Run YOLOv5 detection
        result = subprocess.run(
            ['python3', 'detect.py', 
             '--weights', 'yolov5s.pt',
             '--source', download_path,
             '--save-txt',
             '--project', '/tmp'],
            capture_output=True,
            text=True
        )
        
        print(f"YOLOv5 stdout: {result.stdout}")
        print(f"YOLOv5 stderr: {result.stderr}")
        
        # Save result to S3
        result_key = f'results/{os.path.basename(image_key)}_result.txt'
        s3_client.put_object(
            Bucket=bucket_name,
            Key=result_key,
            Body=result.stdout
        )
        print(f"Results saved to: s3://{bucket_name}/{result_key}")
        
        # Clean up temp file
        if os.path.exists(download_path):
            os.remove(download_path)
        
        return {
            'statusCode': 200,
            'headers': {
                'Content-Type': 'application/json',
                'Access-Control-Allow-Origin': '*'
            },
            'body': json.dumps({
                'message': 'Detection complete',
                'image': image_key,
                'result': result.stdout,
                'saved_to': result_key,
                'bucket': bucket_name
            })
        }
        
    except KeyError as e:
        print(f"Missing parameter: {str(e)}")
        return {
            'statusCode': 400,
            'body': json.dumps({
                'error': f'Missing required parameter: {str(e)}',
                'usage': 'Pass ?bucket=BUCKET_NAME&key=IMAGE_KEY'
            })
        }
    except Exception as e:
        print(f"Error: {str(e)}")
        return {
            'statusCode': 500,
            'body': json.dumps({'error': str(e)})
        }
