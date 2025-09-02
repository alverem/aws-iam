### IAM Users
## Group 1

resource "aws_iam_user" "engine" {
    name = "engine"
}

resource "aws_iam_user" "ci" {
    name = "ci"
}

resource "aws_iam_access_key" "engine" {
    user = aws_iam_user.engine.name
}

resource "aws_iam_access_key" "ci" {
    user = aws_iam_user.ci.name
}

## Group 2

resource "aws_iam_user" "denys" {
    name = "Denys Platon"
}

resource "random_password" "denys" {
  length  = 16
  special = true
}

resource "aws_iam_user_login_profile" "denys" {
    user    = aws_iam_user.denys.name
    password_reset_required = true
    password = random_password.denys.result
}

resource "aws_secretsmanager_secret_version" "denys" {
  secret_id     = aws_secretsmanager_secret.denys.id
  secret_string = random_password.denys.result
}

resource "aws_secretsmanager_secret" "denys" {
  name = "denys-password"
}

resource "aws_iam_user" "ivan" {
    name = "Ivan Petrenko"
}

resource "random_password" "denys" {
  length  = 16
  special = true
}

resource "aws_iam_user_login_profile" "denys" {
    user    = aws_iam_user.denys.name
    password_reset_required = true
    password = random_password.denys.result
}

resource "aws_iam_user_login_profile" "ivan" {
    user    = aws_iam_user.ivan.name
    password_reset_required = true
    password = random_password.ivan.result
}

resource "aws_secretsmanager_secret" "ivan" {
    name = "ivan-password"
}

resource "aws_secretsmanager_secret_version" "ivan" {
  secret_id     = aws_secretsmanager_secret.ivan.id
  secret_string = random_password.ivan.result
}