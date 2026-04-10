import json

def lambda_handler(event, context):
    # event contains input data
    # context provides information about execution
    return {
        'statusCode': 200,
        'body': json.dumps({'message': 'Hello from Lambda!'})
    }
