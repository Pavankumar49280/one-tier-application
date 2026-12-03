resource "aws_ecr_repository" "myrepo" {
  tags = {
    Name = "myrepo"
  }
  name                 = "myrepo"
  image_tag_mutability = "MUTABLE"

}