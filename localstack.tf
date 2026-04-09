provider "aws" {
  access_key = "my-secret-key"
  secret_key = "my-secret-key"
  region     = "us-east-1"
  
  s3_use_path_style           = true
  skip_credentials_validation = true
  skip_metadata_api_check     = true
 
  endpoints {
    # bedrock = "http://localhost:4566"
    # codeconnections = "http://localhost:4566"
    s3 = "http://s3.localhost.localstack.cloud:4566"
  }
}
  
