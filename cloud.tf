terraform {
  cloud {
    hostname     = "app.eu.terraform.io"
    organization = "felixsidi-org"

    workspaces {
      name = "infc-w3-ws"
    }
  }
}
