variable "project_name" {
  description = "Project 5 EKS lab"
  type        = string
  default     = "project5-eks"
}

variable "vpc_cidr" {
  description = "Dedicated Project 5 VPC CIDR"
  type        = string
  default     = "10.30.0.0/16"
}

variable "availability_zones" {
  description = "Availability Zones for the EKS lab"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs"
  type        = list(string)
  default     = ["10.30.1.0/24", "10.30.2.0/24"]
}

variable "cluster_public_access_cidrs" {
  description = "Allowed public IP addresses for EKS API access"
  type        = list(string)
  default     = ["152.59.109.208/32"]
}
