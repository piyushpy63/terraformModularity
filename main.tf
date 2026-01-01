module "infra-app" {
    
    source = "./infra-modules"
    bucket_name = "piyushmodule"
    env = "dev"
    instance_count = 2
    instance_type = "t3.micro"
    ami_id = "*"
    hash_key = "studentID"

}
