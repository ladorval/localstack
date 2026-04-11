FROM python:3.10-slim

# Install `dig` and `ip` to help diagnose networking
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    dnsutils \
    iproute2 \
    p7zip-full \
    curl
RUN python3 -m pip install \
    boto3 \
    awscli \
    awscli-local \
    aws-sam-cli 
COPY main.py /main.py
COPY my-project /my-project
RUN chmod +x /main.py
CMD ["python", "/main.py"]
