module "cloudflare" {
  source               = "./modules/cloudflare"
  cloudflare_api_token = var.cloudflare_api_token
  cloudflare_zone_id   = var.cloudflare_zone_id
  txt_records = [
    {
      "name" : "_dmarc.mail",
      "value" : "v=DMARC1; p=quarantine; pct=100; adkim=s; aspf=s",
      "comment" : "SimpleLogin",
    },
    {
      "name" : "mail"
      "value" : "v=spf1 include:simplelogin.co ~all",
      "comment" : "SimpleLogin",
    },
    {
      "name" : "mail",
      "value" : "sl-verification=iexaqmuqgizrxuitllmharfijvpqla",
      "comment" : "SimpleLogin",
    },
    {
      "name" : "thesammy2010.com",
      "value" : "sl-verification=lbujgkpdypcdikfpracxopphygazun",
      "comment" : "SimpleLogin",
    },
    {
      "name" : "thesammy2010.com",
      "value" : "v=spf1 include:simplelogin.co ~all",
      "comment" : "SimpleLogin"
    },
    {
      "name" : "_dmarc",
      "value" : "v=DMARC1; p=quarantine; pct=100; adkim=s; aspf=s",
      "comment" : "SimpleLogin"
    },
    {

      "name" : "_github-pages-challenge-thesammy2010",
      "value" : "d0ceb10994227267613bf5287f1788",
      "comment" : "GitHub"
    },
    {
      "name" : "_github-pages-challenge-thesammy2010.squash",
      "value" : "5b37f078440fa6efcf6ae5b2ec1713",
      "comment" : "GitHub",
    },
  ]
  a_records = [
    {
      "name" : "mail"
      "value" : "192.0.2.1",
      "proxied" : true,
      "comment" : "SimpleLogin",
    },
    {
      "name" : "thesammy2010.com",
      "value" : "185.199.111.153",
      "comment" : "GitHub",
      "proxied" : true,
    },
    {
      "name" : "thesammy2010.com",
      "value" : "185.199.110.153",
      "comment" : "GitHub",
      "proxied" : true,
    },
    {
      "name" : "thesammy2010.com",
      "value" : "185.199.109.153",
      "comment" : "GitHub",
      "proxied" : true,
    },
    {
      "name" : "thesammy2010.com",
      "value" : "185.199.108.153",
      "comment" : "GitHub",
      "proxied" : true,
    },
    {
      "name" : "api.thesammy2010.com",
      "value" : "66.241.125.223",
      "comment" : "Fly.io",
      "proxied" : false
    },
    {
      "name" : "local.thesammy2010.com",
      "value" : "127.0.0.1",
      "comment" : "Local development, for Sign in with Apple on the squash site",
    },
  ]
  aaaa_records = [
    {
      "name" : "thesammy2010.com",
      "value" : "2606:50c0:8003::153",
      "comment" : "GitHub",
      "proxied" : true,
    },
    {
      "name" : "thesammy2010.com",
      "value" : "2606:50c0:8002::153",
      "comment" : "GitHub",
      "proxied" : true,
    },
    {
      "name" : "thesammy2010.com",
      "value" : "2606:50c0:8001::153",
      "comment" : "GitHub",
      "proxied" : true,
    },
    {
      "name" : "thesammy2010.com",
      "value" : "2606:50c0:8000::153",
      "comment" : "GitHub",
      "proxied" : true,
    },
    {
      "name" : "api.thesammy2010.com",
      "value" : "2a09:8280:1::79:10c6:0",
      "comment" : "Fly.io",
      "proxied" : false
    },
  ]
  cname_records = [
    {
      "name" : "dkim._domainkey.mail",
      "value" : "dkim._domainkey.simplelogin.co",
      "comment" : "SimpleLogin",
    },
    {
      "name" : "dkim._domainkey.thesammy2010.com",
      "value" : "dkim._domainkey.simplelogin.co",
      "comment" : "SimpleLogin",
    },
    {
      "name" : "dkim02._domainkey.thesammy2010.com",
      "value" : "dkim02._domainkey.simplelogin.co.",
      "comment" : "SimpleLogin",
    },
    {
      "name" : "dkim03._domainkey.thesammy2010.com",
      "value" : "dkim03._domainkey.simplelogin.co.",
      "comment" : "SimpleLogin",
    },
    {
      "name" : "_acme-challenge.api.thesammy2010.com",
      "value" : "api.thesammy2010.com.961xoy.flydns.net.",
      "comment" : "Fly.io"
    },
    {
      "name" : "squash.thesammy2010.com",
      "value" : "how2squash-web.pages.dev",
      "comment" : "How2Squash's website, on Cloudflare Pages (squash_site.tf)",
      "proxied" : true
    }
  ]
  mx_records = [
    {
      "name" : "mail",
      "value" : "mx1.simplelogin.co",
      "priority" : 10,
      "comment" : "SimpleLogin",
    },
    {
      "name" : "mail",
      "value" : "mx2.simplelogin.co",
      "priority" : 20,
      "comment" : "SimpleLogin"
    },
    {
      "name" : "thesammy2010.com",
      "value" : "mx1.simplelogin.co",
      "priority" : 10,
      "comment" : "SimpleLogin",
    },
    {
      "name" : "thesammy2010.com",
      "value" : "mx2.simplelogin.co",
      "priority" : 20,
      "comment" : "SimpleLogin"
    },
  ]
}

# The squash CNAME changed target (GitHub Pages to Cloudflare Pages), which
# changes its key in the module. Moved, it's updated in place rather than a
# new record made beside the old one, which Cloudflare refuses for a CNAME.
moved {
  from = module.cloudflare.cloudflare_record.CNAME["squash.thesammy2010.com-3be1b0b33a216d2a9dcec4ec47045d98ed9df923"]
  to   = module.cloudflare.cloudflare_record.CNAME["squash.thesammy2010.com-f1a886779d0826e7566a598fc22497cb47d677bc"]
}
