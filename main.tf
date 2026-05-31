resource "aws_s3_bucket" "website_bucket" {
    bucket = var.bucket_name
  
}

resource "aws_s3_object" "index" {
    bucket = aws_s3_bucket.website_bucket.id
    key = "index.html"
    source = "../website/index.html"
    content_type = "text/html"

    etag = filemd5("../website/index.html")
}
resource "aws_s3_object" "script" {
    bucket = aws_s3_bucket.website_bucket.id
    key = "script.js"
    source = "../website/script.js"
    content_type = "application/javascript"
     etag = filemd5("../website/script.js")

}
resource "aws_s3_object" "css" {
    bucket = aws_s3_bucket.website_bucket.id
    key = "style.css"
    source = "../website/style.css"
    content_type = "text/css"

  etag = filemd5("../website/style.css")
}

resource "aws_cloudfront_origin_access_control" "website_oac" {
    name = "website-oac"
    description = "OAC for static website"
    origin_access_control_origin_type = "s3"
    signing_behavior = "always"
    signing_protocol = "sigv4"
  
}
resource "aws_cloudfront_distribution" "website" {
    enabled = true
    default_root_object = "index.html"

    origin {
      domain_name = aws_s3_bucket.website_bucket.bucket_regional_domain_name
      origin_id = "s3-origin"
      origin_access_control_id = aws_cloudfront_origin_access_control.website_oac.id

    }
    default_cache_behavior {
      target_origin_id = "s3-origin"
      viewer_protocol_policy = "redirect-to-https"

      allowed_methods = ["GET","HEAD"]
      cached_methods = ["GET","HEAD"]

      forwarded_values {
        query_string = false

        cookies {
          forward = "none"

        }
      }
    }
    restrictions {
      geo_restriction {
        restriction_type = "none"

      }
    }
    viewer_certificate {
      cloudfront_default_certificate = true
    }
  
}
data "aws_iam_policy_document" "website_policy" {
    statement {
      actions = ["s3:GetObject"]

      resources = [
        "${aws_s3_bucket.website_bucket.arn}/*"

      ]
      principals {
        type = "Service"
        identifiers = ["cloudfront.amazonaws.com"]
 
      }
      condition {
        test = "StringEquals"
        variable = "AWS:SourceArn"

        values = [
            aws_cloudfront_distribution.website.arn

        ]

      }
    }
  
}
resource "aws_s3_bucket_policy" "website_policy" {
    bucket = aws_s3_bucket.website_bucket.id
    policy = data.aws_iam_policy_document.website_policy.json

  
}