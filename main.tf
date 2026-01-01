module "infra-app" {
    
    source = "./infra-modules"
    bucket_name = "piyushmodule"
    env = "dev"
    instance_count = 2
    instance_type = "t3.micro"
    ami_id = "ami-0ecb62995f68bb549"
    hash_key = "studentID"

}