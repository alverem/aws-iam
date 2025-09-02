resource "aws_iam_group_membership" "group_1" {
  name = "group_1-membership"

  users = [
    aws_iam_user.engine.name,
    aws_iam_user.ci.name
  ]
  group = aws_iam_group.group_1.name
}

resource "aws_iam_group_membership" "group_2" {
  name = "group_2-membership"

  users = [
    aws_iam_user.denys.name,
    aws_iam_user.ivan.name
  ]
  group = aws_iam_group.group_2.name
}