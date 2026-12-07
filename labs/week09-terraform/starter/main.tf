terraform {
  required_providers {
    local  = { source = "hashicorp/local" }
    random = { source = "hashicorp/random" }
  }
}

variable "sites" {
  description = "Network sites to generate config files for"
  type        = list(string)
}

resource "random_id" "deploy" {
  byte_length = 4
}

# resource لكل site: ملف config
resource "local_file" "site" {
  for_each = toset(var.sites)
  filename = "${path.module}/out/site-${each.key}.txt"
  content  = "site=${each.key}\ndeploy_id=${random_id.deploy.hex}\n"
}

output "deploy_id" {
  value = random_id.deploy.hex
}

output "files" {
  value = [for f in local_file.site : f.filename]
}
