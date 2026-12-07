resource "aws_instance" "myinstance" {
    for_each = var.instance_names
  ami           = var.ami_id
  instance_type = each.value.instance_type
  key_name      = var.key_name
  root_block_device {
    volume_size = each.value.volume_size
  }
  tags = {
    Name = each.value.name
  }
lifecycle {
    prevent_destroy = true
  }
}