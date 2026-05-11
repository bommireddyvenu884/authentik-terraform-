resource "kubernetes_namespace" "authentik" {
  metadata {
    name = "authentik"
  }
}

resource "kubernetes_persistent_volume" "authentik_db" {
  metadata {
    name = "authentik-db-pv"
  }
  spec {
    capacity {
      storage = "10Gi"
    }
    access_modes = ["ReadWriteOnce"]
    host_path {
      path = "/data/authentik/db"
    }
  }
}

resource "kubernetes_persistent_volume_claim" "authentik_db" {
  metadata {
    name      = "authentik-db-pvc"
    namespace = kubernetes_namespace.authentik.metadata[0].name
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

resource "kubernetes_deployment" "authentik_db" {
  metadata {
    name      = "authentik-db"
    namespace = kubernetes_namespace.authentik.metadata[0].name
    labels = {
      app = "authentik-db"
    }
  }
  spec {
    replicas = 1
    selector {
      match_labels = {
        app = "authentik-db"
      }
    }
    template {
      metadata {
        labels = {
          app = "authentik-db"
        }
      }
      spec {
        container {
          name  = "authentik-db"
          image = "postgres:latest"
          ports {
            container_port = 5432
          }
          env {
            name  = "POSTGRES_DB"
            value = "authentik"
          }
          env {
            name  = "POSTGRES_USER"
            value = "authentik_user"
          }
          env {
            name  = "POSTGRES_PASSWORD"
            value = "secure_password"
          }
          volume_mount {
            mount_path = "/var/lib/postgresql/data"
            name       = "authentik-db-storage"
          }
        }
        volume {
          name = "authentik-db-storage"
          persistent_volume_claim {
            claim_name = kubernetes_persistent_volume_claim.authentik_db.metadata[0].name
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "authentik_db" {
  metadata {
    name      = "authentik-db"
    namespace = kubernetes_namespace.authentik.metadata[0].name
  }
  spec {
    selector = {
      app = "authentik-db"
    }
    port {
      port        = 5432
      target_port = 5432
    }
    type = "ClusterIP"
  }
}