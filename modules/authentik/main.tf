terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.20"
    }
  }
}

provider "kubernetes" {
  host                   = var.cluster_endpoint
  cluster_ca_certificate = var.cluster_ca_cert
  token                  = var.cluster_token
}

resource "kubernetes_namespace" "authentik" {
  metadata {
    name = var.namespace
  }
}

resource "kubernetes_deployment" "authentik" {
  metadata {
    name      = "authentik"
    namespace = kubernetes_namespace.authentik.metadata[0].name
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "authentik"
      }
    }

    template {
      metadata {
        labels = {
          app = "authentik"
        }
      }

      spec {
        container {
          name  = "authentik"
          image = "goauthentik/authentik:latest"

          ports {
            container_port = 9000
          }

          env {
            name  = "DATABASE_URL"
            value = "postgres://authentik:password@authentik-database:5432/authentik"
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "authentik" {
  metadata {
    name      = "authentik"
    namespace = kubernetes_namespace.authentik.metadata[0].name
  }

  spec {
    selector = {
      app = kubernetes_deployment.authentik.metadata[0].labels.app
    }

    port {
      port        = 80
      target_port = 9000
    }

    type = "ClusterIP"
  }
}

resource "kubernetes_ingress" "authentik" {
  metadata {
    name      = "authentik-ingress"
    namespace = kubernetes_namespace.authentik.metadata[0].name
  }

  spec {
    rule {
      http {
        path {
          path = "/"
          path_type = "Prefix"

          backend {
            service {
              name = kubernetes_service.authentik.metadata[0].name
              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }
}