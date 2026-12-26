package basics 

import "core:fmt"

Cat :: struct {
  name:string,
  age:int,
}

structs :: proc ()-> Cat {
  cat1: Cat

  cat1.name = "Pontus"
  cat1.age = 7

  return cat1
}