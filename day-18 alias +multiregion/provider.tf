##creating a provider block for AWS with alias and multi-region support

provider "aws" {
  alias  = "devregion"
  region = "us-east-1"
}

provider "aws" {
  alias  = "nonprodregion"
  region = "us-west-2"
}

provider "aws" {
  alias  = "prodregion"
  region = "eu-central-1"
}
