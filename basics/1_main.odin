package basics 

import "core:fmt"

main :: proc() {
  fmt.println("Hellope")
  variables()
  returnVal := loops(5)
  fmt.println(returnVal)

  Cat := structs()
  fmt.println(Cat)

  init_cat(&Cat)
  fmt.println(Cat)
}