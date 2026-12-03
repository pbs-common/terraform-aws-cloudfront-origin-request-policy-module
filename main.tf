resource "aws_cloudfront_origin_request_policy" "origin_request_policy" {
  name    = local.name
  comment = local.comment
  cookies_config {
    cookie_behavior = var.cookie_behavior
    # Only render the nested block when there are items. AWS does not store an
    # empty block, so rendering one always produces a perpetual diff.
    dynamic "cookies" {
      for_each = length(var.cookies) > 0 ? [1] : []
      content {
        items = var.cookies
      }
    }
  }
  headers_config {
    header_behavior = var.header_behavior
    dynamic "headers" {
      for_each = length(var.headers) > 0 ? [1] : []
      content {
        items = var.headers
      }
    }
  }
  query_strings_config {
    query_string_behavior = var.query_string_behavior
    dynamic "query_strings" {
      for_each = length(var.query_strings) > 0 ? [1] : []
      content {
        items = var.query_strings
      }
    }
  }
}
