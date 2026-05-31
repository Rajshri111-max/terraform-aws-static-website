resource "aws_s3_bucket" "website_bucket" {
    bucket = var.bucket_name
  
}

resource "aws_s3_object" "index" {
    bucket = aws_s3_bucket.website_bucket.id
    key = "index.html"
    source = "../website/index.html"
    content_type = "text/html"
}
resource "aws_s3_object" "script" {
    bucket = aws_s3_bucket.website_bucket.id
    key = "script.js"
    source = "../website/script.js"
    content_type = "application/javascript"

}
resource "aws_s3_object" "css" {
    bucket = aws_s3_bucket.website_bucket.id
    key = "style.css"
    source = "../website/style.css"
    content_type = "text/css"
  
}
