resource "aws_route53_zone" "z" {
  name = var.zone_name
}

resource "aws_route53_record" "www" {
  zone_id = aws_route53_zone.z.zone_id
  name    = "www.${aws_route53_zone.z.name}"
  type    = "A"
  ttl     = 300
  records = ["1.2.3.4"]
}

output "zone_id" { value = aws_route53_zone.z.zone_id }
output "record_fqdn" { value = aws_route53_record.www.fqdn }
