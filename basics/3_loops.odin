package basics

import "core:fmt"

loops :: proc(n:int) -> int {

  fmt.println(n)

  i : int

  for j in 0..< n {
    fmt.println(j)
    i+=1
  }
  
  return i 
}