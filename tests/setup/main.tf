# tells Terraform to download and use version 3.5.1 of the Random provider
terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "3.5.1"
    }
  }
}

# Generate a random name
# NOTE that length = 4 means four words, rather than four characters.
resource "random_pet" "bucket_prefix" {
  length = 4
}

# Export the generated name inside bucket_prefix
output "bucket_prefix" {
  value = random_pet.bucket_prefix.id
}