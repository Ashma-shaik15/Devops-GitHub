
resource "random_pet" "mypet" {
  prefix    = "mr"
  separator = "."
  length    = 1
}

resource "local_file" "pet" {
  filename = "pets.txt"
  content  = "My cat name is ${random_pet.mypet.id}"
}
