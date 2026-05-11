resource "kubernetes_persistent_volume" "authentik_backup" {
  metadata {
    name = "authentik-backup-pv"
  }

  spec {
    capacity {
      storage = "10Gi"
    }
    access_modes = ["ReadWriteOnce"]
    host_path {
      path = "/mnt/data/authentik-backup"
    }
  }
}

resource "kubernetes_persistent_volume_claim" "authentik_backup" {
  metadata {
    name = "authentik-backup-pvc"
  }

  spec {
    access_modes = ["ReadWriteOnce"]
    resources {
      requests {
        storage = "10Gi"
      }
    }
  }
}

resource "kubernetes_job" "authentik_backup_job" {
  metadata {
    name = "authentik-backup-job"
  }

  spec {
    template {
      metadata {
        labels = {
          app = "authentik"
        }
      }

      spec {
        container {
          name  = "authentik-backup"
          image = "your-backup-image:latest" # Replace with your backup image

          command = [
            "/bin/sh",
            "-c",
            "your-backup-command" # Replace with your backup command
          ]

          volume_mount {
            name      = "backup-storage"
            mount_path = "/backup"
          }
        }

        restart_policy = "OnFailure"

        volume {
          name = "backup-storage"

          persistent_volume_claim {
            claim_name = kubernetes_persistent_volume_claim.authentik_backup.metadata[0].name
          }
        }
      }
    }
  }
}