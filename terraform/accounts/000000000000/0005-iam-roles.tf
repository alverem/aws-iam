data "template_file" "role_assume_role_policy" {
  template = file("${path.module}/json/iam_assume_role_policy.json")
}


#### IAM Role A
resource "aws_iam_role" "role_a" {
    name               = "role_a"
    assume_role_policy = data.template_file.role_assume_role_policy.rendered
}

data "template_file" "role_a_policy" {
    template = file("${path.module}/json/iam_role_a_policy.json")
}

resource "aws_iam_policy" "role_a" {
    name        = "role_a_policy"
    policy     = data.template_file.role_a_policy.rendered
}

resource "aws_iam_policy_attachment" "role_a" {
    policy_arn = aws_iam_policy.role_a.arn
    role       = aws_iam_role.role_a.name
}

#### IAM Role B
resource "aws_iam_role" "role_b" {
    name               = "role_b"
    assume_role_policy = data.template_file.role_assume_role_policy.rendered
}

data "template_file" "role_b_policy" {
    template = file("${path.module}/json/iam_role_b_policy.json")
}

resource "aws_iam_policy" "role_b" {
    name        = "role_b_policy"
    policy     = data.template_file.role_b_policy.rendered
}

resource "aws_iam_policy_attachment" "role_b" {
    policy_arn = aws_iam_policy.role_b.arn
    role       = aws_iam_role.role_b.name
}