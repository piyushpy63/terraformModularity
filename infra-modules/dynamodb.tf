 module "dynamodb_table" {
  source   = "terraform-aws-modules/dynamodb-table/aws"

  name     = "${var.env}-dynamoTable"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = var.hash_key
  attributes = [
    {
      name = var.hash_key
      type = "S"
    }
  ]

  tags = {
    Terraform   = "true"
    Name = "${var.env}-dynamodb_table"
    Environment = var.env 
  }
}