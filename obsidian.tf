resource "kubernetes_namespace" "obsidian" {
  metadata {
    annotations = {
      name = "obsidian"
    }
    name = "obsidian"
  }
}

resource "kubernetes_secret" "couchdb_admin" {
  metadata {
    name      = "couchdb-admin"
    namespace = kubernetes_namespace.obsidian.id
  }

  data = {
    adminUsername    = "admin"
    adminPassword    = data.sops_file.secrets.data.couchdb_admin_password
    cookieAuthSecret = data.sops_file.secrets.data.couchdb_cookie_auth_secret
    erlangCookie     = data.sops_file.secrets.data.couchdb_erlang_cookie
  }
}

resource "kubernetes_secret" "obsidian_web_auth" {
  metadata {
    name      = "obsidian-web-auth"
    namespace = kubernetes_namespace.obsidian.id
  }

  data = {
    username = "benr"
    password = data.sops_file.secrets.data.obsidian_web_password
  }
}
