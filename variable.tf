variable "ami_id" {
  description = "The ID of the AMI to use for the instance."
  type        = string
}

variable "instance_type" {
  description = "The type of instance to create."
  type        = string

  validation {
        condition = contains (["t3.micro", "t3.small", "t3.medium"], var.instance_type)
        error_message = "Instance type must be one of: t3.micro, t3.small, t3.medium."
    }
}

variable "sg_ids" {
    type = list 
}

variable "tags" {
    type = map
}