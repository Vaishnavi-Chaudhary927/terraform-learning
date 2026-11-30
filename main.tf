resource "terraform_data" "first_project" {
  input = "my first terraform project"
}
output "project_message" {
  value = terraform_data.first_project.output
}