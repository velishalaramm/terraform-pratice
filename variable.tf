variable "ami_id" {
  description = "The ID of the AMI to use for the instance"
  type        = string
  default     = "ami-03131b864b200af53" # Example AMI ID, replace with your own
  
}



variable "key_name" {
  description = "The name of the key pair to use for the instance"
  type        = string
  default     = "pratice" # Replace with your own key pair name
}


variable "instance_names" {
  description = "A map of instance names to their configurations"
  type = map(object({
    instance_type = string
    volume_size   = number
    name          = string
  }))
  default = {
    "instance1" = {
      instance_type = "t3.micro"
      volume_size   = 8
      name          = "Web Server Instance"
    },
    "instance2" = {
      instance_type = "c7i-flex.large"
      volume_size   = 16
      name          = "Database Instance"
    },
    "instance3" = {
      instance_type = "t3.micro"
      volume_size   = 12
      name          = "Application Server Instance"
    },
    "instance4" = {
      instance_type = "t3.micro"
      volume_size   = 8
      name          = "Backup Server Instance"
    }
  }
}

