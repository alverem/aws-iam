resource "aws_iam_group_policy_attachment" "group_1" {
  group      = aws_iam_group.group_1.name
  policy_arn = "some:policy:arn:for:group_1"
}

resource "aws_iam_group_policy_attachment" "group_2" {
  group      = aws_iam_group.group_2.name
  policy_arn = "some:policy:arn:for:group_2"
}
