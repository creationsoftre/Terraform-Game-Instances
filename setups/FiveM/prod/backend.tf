terraform {
  cloud {
    organization = "TerrorTownRP"

    workspaces {
      name = "TerrorTownRP-Prod"
    }
  }
}