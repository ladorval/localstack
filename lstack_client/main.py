#!/usr/bin/env python

import boto3

s3 = boto3.client("s3", endpoint_url="http://aldlstk:4566")
print(s3.list_buckets())
