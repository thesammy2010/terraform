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

# Old links go to the same page on the squash site: thesammy2010.com/squash
# without the /squash, and How2Squash's own pages (privacy, support, the
# app's page) keeping their paths. The .well-known files on thesammy2010.com
# aren't redirected, so the iPhone app still reads which links there it opens
# itself. Made only once the site's deployed: before, it sent every old
# squash link to a site that wasn't there (#28).
resource "cloudflare_ruleset" "squash_redirect" {
  zone_id     = var.cloudflare_zone_id
  name        = "Redirects"
  description = "Redirects from thesammy2010.com"
  kind        = "zone"
  phase       = "http_request_dynamic_redirect"

  rules {
    description = "thesammy2010.com/squash to squash.thesammy2010.com"
    expression  = "(http.host eq \"thesammy2010.com\" and http.request.uri.path eq \"/squash\")"
    action      = "redirect"
    action_parameters {
      from_value {
        status_code           = 301
        preserve_query_string = true
        target_url {
          value = "https://squash.thesammy2010.com/"
        }
      }
    }
  }

  rules {
    description = "thesammy2010.com/squash/* to the same path on squash.thesammy2010.com"
    expression  = "(http.host eq \"thesammy2010.com\" and starts_with(http.request.uri.path, \"/squash/\"))"
    action      = "redirect"
    action_parameters {
      from_value {
        status_code = 301
        # The full URI has the query on it already
        preserve_query_string = false
        target_url {
          expression = "wildcard_replace(http.request.full_uri, \"*://thesammy2010.com/squash/*\", \"https://squash.thesammy2010.com/$${2}\")"
        }
      }
    }
  }

  rules {
    description = "How2Squash's privacy, support and app pages to squash.thesammy2010.com"
    expression  = "(http.host eq \"thesammy2010.com\" and (http.request.uri.path in {\"/privacy\" \"/support\" \"/how2squash\"} or starts_with(http.request.uri.path, \"/how2squash/\")))"
    action      = "redirect"
    action_parameters {
      from_value {
        status_code           = 301
        preserve_query_string = true
        target_url {
          expression = "concat(\"https://squash.thesammy2010.com\", http.request.uri.path)"
        }
      }
    }
  }
}
