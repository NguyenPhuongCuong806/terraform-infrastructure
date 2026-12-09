output "cuong-123-public-sg" {
  value = aws_security_group.cuong-123-public-sg.id
}

output "cuong-123-private-sg" {
  value = aws_security_group.cuong-123-private-sg.id
}

output "storage-sg" {
  value = aws_security_group.storage-backend-sg.id
}

output "backend-sg" {
  value = aws_security_group.application-backend-sg.id
}