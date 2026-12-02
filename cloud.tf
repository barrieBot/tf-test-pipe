#
# File that defines the connection to Terraform HCP to store the state of the deployment
#

terraform {
  # Link to the Terraform HCP platform to store the deployment state
  cloud {
    hostname     = "app.eu.terraform.io" # adress is the eu platform of terraform
    organization = "felixsidi-org"       # name of the organization used

    workspaces {
      name = "infc-w3-ws" # name of the used workspace where the state is stored
    }
  }
}
