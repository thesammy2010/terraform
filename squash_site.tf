# How2Squash's website, squash.thesammy2010.com, which used to be
# thesammy2010.com/squash (the API's ADR 0031).

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}

# The account the zone belongs to, which Pages projects are made in, read
# rather than set as a variable of its own
data "cloudflare_zone" "main" {
  zone_id = var.cloudflare_zone_id
}

# A direct-upload project: the squash.thesammy2010.com repo deploys its
# build with `wrangler pages deploy`, as GitHub Actions don't run on that
# private repo, so there's no Git source here. The token needs Account >
# Cloudflare Pages: Edit.
resource "cloudflare_pages_project" "squash" {
  account_id        = data.cloudflare_zone.main.account_id
  name              = "how2squash-web"
  production_branch = "main"
}

# Served on the CNAME in cloudflare.tf
resource "cloudflare_pages_domain" "squash" {
  account_id   = data.cloudflare_zone.main.account_id
  project_name = cloudflare_pages_project.squash.name
  domain       = "squash.thesammy2010.com"
}

# The redirect from thesammy2010.com/squash comes in its own pull request,
# once the site is deployed here and works: made before, it sends every old
# squash link to a site that isn't there.
