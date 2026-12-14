terraform {
  required_version = "~> 1.8"

  # Local backend: terraform.tfstate is committed, encrypted with var.state_passphrase
  encryption {
    key_provider "pbkdf2" "state" {
      passphrase = var.state_passphrase
    }

    method "aes_gcm" "state" {
      keys = key_provider.pbkdf2.state
    }

    state {
      method   = method.aes_gcm.state
      enforced = true
    }

    plan {
      method   = method.aes_gcm.state
      enforced = true
    }
  }

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.30.0"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 3.6.0"
    }

    http = {
      source  = "hashicorp/http"
      version = "~> 3.6.0"
    }
  }
}

provider "cloudflare" {
  email   = var.cloudflare_email
  api_key = var.cloudflare_api_key
}

provider "kubernetes" {
  # Use KUBE_CONFIG_PATH environment variables
  # Or in cluster service account
}
