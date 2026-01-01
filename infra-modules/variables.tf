variable "bucket_name" {

    description = "this is bucket name"
    type = string
}

variable "env" {

    description = "this is enviornment"
    type = string
  
}

variable "instance_count" {

    description = "this is instance count"
    type = number

}

variable "instance_type" {

    description = "this is instance type"
    type = string
  
}

variable "ami_id" {

    description = "this is ami id"
    type = string
}

variable "hash_key" {
    description = "this is hash key"
    type = string
}