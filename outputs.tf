

output "instance_id" {
    value = {for key, value in aws_instance.module_instance: key => value.id}
  
}