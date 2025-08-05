terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

# Simple S3 bucket
resource "aws_s3_bucket" "demo" {
  bucket = "atlantis-demo-${random_id.bucket_suffix.hex}"
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

# Basic VPC
resource "aws_vpc" "demo" {
  cidr_block = "10.0.0.0/16"
  
  tags = {
    Name = "atlantis-demo-vpc"
  }
}