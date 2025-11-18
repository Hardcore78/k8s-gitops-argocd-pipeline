variable "ssh_public_key" {
  description = "Clé SSH publique pour l'utilisateur devops"
  type        = string
}

variable "k3s_token" {
  type        = string
  description = "Token partagé pour le cluster k3s"
}

variable "gitlab_token" {
  description = "Token GitLab pour Argo CD"
  type        = string
  sensitive   = true
}

