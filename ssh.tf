resource "aws_key_pair" "keypair" {
  key_name   = "cmtr-a7qm9ixv-keypair"
  public_key = var.ssh_key

  tags = {
    Project = "epam-tf-lab"
    ID      = "cmtr-a7qm9ixv"
  }
}