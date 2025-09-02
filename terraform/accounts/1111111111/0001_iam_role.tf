### IAM Role C
data "aws_iam_policy_document" "role_c_assume_role_policy" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Principal"
      identifiers = ["aws:iam::000000000000:role/role_b"]
    }
  }
}

resource "aws_iam_role" "role_c" {
    name               = "role_c"
    assume_role_policy = data.aws_iam_policy_document.role_c_assume_role_policy.json
}

data "template_file" "role_c_policy" {
    template = file("${path.module}/json/iam_role_c_policy.json")
}

resource "aws_iam_policy" "role_c" {
    name        = "role_c_policy"
    policy     = data.template_file.role_c_policy.rendered
}

resource "aws_iam_policy_attachment" "role_c" {
    policy_arn = aws_iam_policy.role_c.arn
    role       = aws_iam_role.role_c.name
}
