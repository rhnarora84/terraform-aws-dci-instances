

provider "aws" {
    region = "us-east-1"
  
}

module "instances" {
    source = "./module/instances"

    instance_config_map = {
        "us-east-1" = {
            instance_type = "t2.micro"
            ami = "ami-00ca32bbc84273381"
            ebs = true

        }

        "eu-central-1" = {
            instance_type = "t3.micro"
            ami = "ami-015cbce10f839bd0c"
            ebs = false

        }



    }

    
  
}