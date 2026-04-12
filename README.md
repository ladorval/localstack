The provider for this project is docker_minio defined in ../minio.

### Inside of localstack
To run the backend, run:

```docker compose up```

To connect to the backend
```
cd ./lstack_client/ && docker compose run mycontainer python -c "import boto3;
ec2 = boto3.client('ec2',region_name='us-east-1');
response = ec2.describe_instances(); 
print(response)"
```


## LocalStack
# Ec2 interactions

## List instances.
### print all Reservations.
```
docker compose run mycontainer python -c "import boto3;
ec2 = boto3.client('ec2',region_name='us-east-1');
response = ec2.describe_instances(); 
print(response)"
```

### Print reservation Ids.
```
docker compose run mycontainer python -c "import boto3;
ec2 = boto3.client('ec2',region_name='us-east-1');
response = ec2.describe_instances(); 
print(response['Reservations'][0]['ReservationId'])"
```

### Instance attributes.
instance="response['Reservations'][0]['Instances'][0]['InstanceId']"
image="response['Reservations'][0]['Instances'][0]['ImageId']"
instance_type="response['Reservations'][0]['Instances'][0]['InstanceType']"
# response['Reservations'][0]['Instances'][0]['State']
state="response['Reservations'][0]['Instances'][0]['State']['Name']"
response['Reservations'][0]['Instances'][0]['VpcId']
response['Reservations'][0]['Instances'][0]['SubnetId']
response['Reservations'][0]['Instances'][0]['PublicIpAddress']


```
docker compose run mycontainer python -c "import boto3;
ec2 = boto3.client('ec2',region_name='us-east-1');
response = ec2.describe_instances(); 
for x in range(0, len(response)):
    print('Instance ID:', response['Reservations'][int(x)]['Instances'][0]['InstanceId'], 'Image ID:', response['Reservations'][int(x)]['Instances'][0]['ImageId'], 'Instance State:', response['Reservations'][int(x)]['Instances'][0]['State']['Name'], 'VPC ID:', response['Reservations'][int(x)]['Instances'][0]['VpcId'], 'Public IP:', response['Reservations'][int(x)]['Instances'][0]['PublicIpAddress'] )"
```

# create an instance 
### List available ImageIds.
```
docker compose run mycontainer python -c "import boto3; from pprint import pprint;
ec2 = boto3.client('ec2',region_name='us-east-1');
images=ec2.describe_images();
res = tuple((images['Images'][x]['ImageId'], images['Images'][x]['Name']) for x in range(1,10));
pprint(f'List of servers and their AMI Ids.: {res}')"
```

### Create and run instances.  'ami-1e749f67’, 'ami-35e92e4c'
```
docker compose run mycontainer python -c "import boto3;
ec2 = boto3.client('ec2',region_name='us-east-1',);
instances = ec2.run_instances(ImageId='ami-024f768332f0',InstanceType='machine', MinCount=1,MaxCount=1)"
```

```
docker compose run mycontainer python -c "import boto3;
ec2 = boto3.client('ec2',region_name='us-east-1',);
instances = ec2.run_instances(ImageId= 'ami-1e749f67',InstanceType='t2.micro', MinCount=1,MaxCount=1)"
```

```
docker compose run mycontainer python -c "import boto3;
ec2 = boto3.client('ec2',region_name='us-east-2',);
instances = ec2.run_instances(ImageId='ami-35e92e4c',InstanceType='t2.micro', MinCount=1,MaxCount=1)"
```




