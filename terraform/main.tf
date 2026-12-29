provider "aws" {
    region = "eu-west-3"
}

data "aws_caller_identity" "current" {}

output "user_aws" {
    value = data.aws_caller_identity.current.arn
}