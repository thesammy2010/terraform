# Daily backups of the production Postgres (the Fly app thesammy2010, which
# holds the API's Squash, Finance and Go Heavier data), each a pg_dump.
# The dumps hold real people's personal and financial data, so the bucket
# stays private: never give it an r2.dev or custom domain. The token needs
# Account > Workers R2 Storage: Edit.
#
# The backup job's own access key is made by hand in the dashboard, limited
# to this bucket, so its secret never reaches Terraform's state. Provider 4
# can't set an expiry rule on a bucket, so the job deletes old dumps itself.
resource "cloudflare_r2_bucket" "postgres_backups" {
  account_id = data.cloudflare_zone.main.account_id
  name       = "postgres-backups"
  location   = "WEUR"

  lifecycle {
    # The only copy of production outside Fly
    prevent_destroy = true
    # Only a hint when the bucket's made, and changing it would replace it
    ignore_changes = [location]
  }
}
