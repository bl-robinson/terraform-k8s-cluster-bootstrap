resource "kubernetes_namespace" "obsidian-sam" {
  metadata {
    annotations = {
      name = "obsidian-sam"
    }
    name = "obsidian-sam"
  }
}

resource "kubernetes_secret" "sam_couchdb_admin" {
  metadata {
    name      = "couchdb-admin"
    namespace = kubernetes_namespace.obsidian-sam.id
  }

  data = {
    adminUsername    = "admin"
    adminPassword    = data.sops_file.secrets.data.sam_couchdb_admin_password
    cookieAuthSecret = data.sops_file.secrets.data.sam_couchdb_cookie_auth_secret
    erlangCookie     = data.sops_file.secrets.data.sam_couchdb_erlang_cookie
  }
}
