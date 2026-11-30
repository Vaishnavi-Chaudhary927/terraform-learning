resource "terraform_data" "new_file" {
  input = "new file is created by meme"
}
output "new_file_message" {
  value = terraform_data.new_file.output
}

