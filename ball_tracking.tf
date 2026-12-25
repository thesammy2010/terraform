# Backups of the ball-tracking repo's git-ignored files (labels, models and
# footage), written by its scripts/backup.py. R2 buckets are private unless
# they're given a public address, so never add an r2.dev or custom domain:
# the footage shows real people. The token needs Account > Workers R2
# Storage: Edit.
#
# The script's own access key is made by hand in the dashboard, limited to
# this bucket, so that its secret never reaches Terraform's state.
resource "cloudflare_r2_bucket" "ball_tracking" {
  account_id = data.cloudflare_zone.main.account_id
  name       = "ball-tracking"
  location   = "WEUR"

  lifecycle {
    # The only other copy of labels that were marked by hand
    prevent_destroy = true
    # Only a hint when the bucket's made, and changing it would replace it
    ignore_changes = [location]
  }
}
