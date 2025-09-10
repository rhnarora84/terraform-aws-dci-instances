

resource "aws_instance" "module_instance" {
    for_each = var.instance_config_map
    ami = each.value.ami
    instance_type = each.value.instance_type
    ebs_optimized = each.value.ebs
    region = each.key
    tags = {
        Name = "module_instance_${each.key}"
    }
  
}