# The ball's and players' movement in each tracked rally, a few KB a file,
# written and read only by api.thesammy2010.com, which decides who may see
# one (its ADR 0045). Kept apart from ball-tracking, which holds the footage
# and labels the models learn from, so the API's key can't reach those. R2
# buckets are private unless they're given a public address, so never add an
# r2.dev or custom domain: the files show how real people moved.
#
# The API's own access key is made by hand in the dashboard, limited to this
# bucket, so that its secret never reaches Terraform's state.
resource "cloudflare_r2_bucket" "rally_tracking" {
  account_id = data.cloudflare_zone.main.account_id
  name       = "rally-tracking"
  location   = "WEUR"

  lifecycle {
    # Replays can only be made again while someone still has the video
    prevent_destroy = true
    # Only a hint when the bucket's made, and changing it would replace it
    ignore_changes = [location]
  }
}
