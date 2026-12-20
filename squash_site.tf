# How2Squash's website, squash.thesammy2010.com, which used to be
# thesammy2010.com/squash (the API's ADR 0031).

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}

# The Pages project, its domain and the redirect from thesammy2010.com/squash
# are held back until the token can create Pages projects: the first apply
# made the redirect but not the project, which sent every old squash link to
# a site that wasn't there. They come back with the token fixed and the
# site deployed, in that order.
