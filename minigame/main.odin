package main

import rl "vendor:raylib"

main :: proc() {
	rl.InitWindow(1280, 720, "Balance Game")
	rl.SetTargetFPS(60)

	// Wanted to make a game : x + 3 = 7
	x := [2]int{1, 0}  
	n := [2]int{3, 7} 
	answer := 4       

	for !rl.WindowShouldClose() {
		rl.BeginDrawing()
		rl.ClearBackground(rl.BLACK)

		currentPosition := rl.GetMousePosition()
		isChecked := rl.IsMouseButtonPressed(.LEFT)

		for i in 0..<n[0] {
			box := rl.Rectangle{f32(50+50*i),200,40,40}
			rl.DrawRectangleRec(box, rl.WHITE)


			isInside := rl.CheckCollisionPointRec(currentPosition,box)

			if isInside && isChecked {				
				n[0] = n[0]-1
			}
		}
	
		for j in 0..<n[1] {
			rightBox := rl.Rectangle{f32(500+50*j),200,40,40}
			rl.DrawRectangleRec(rightBox,rl.YELLOW)
			isInside := rl.CheckCollisionPointRec(currentPosition, rightBox)
			if isInside && isChecked {
				n[1] = n[1]-1	
			}
		}		
		
		for i in 0..<x[0] {
			xBox := rl.Rectangle{f32(50*i),200,40,40}
			rl.DrawRectangleRec(xBox,rl.GREEN)
			isInside := rl.CheckCollisionPointRec(currentPosition, xBox)
			if isInside && isChecked {
				x[0] = x[0]-1
			}
		}
		
		for i in 0..<x[1] {
			xBox := rl.Rectangle{f32(450+50*i),200,40,40}
			rl.DrawRectangleRec(xBox,rl.GREEN)
			isInside := rl.CheckCollisionPointRec(currentPosition, xBox)
			if isInside && isChecked {
				x[1] = x[1]-1
			}
		}

		leftWeight := x[0]*answer +n[0]
		rightWeight := x[1]*answer +n[1]

		if leftWeight < rightWeight {
			rl.DrawText("<",100,100,50,rl.WHITE)
		} else if leftWeight > rightWeight {
			rl.DrawText(">",100,100,50,rl.WHITE)
		} else {
			rl.DrawText("=",100,100,50,rl.WHITE)
		}
		

		if (leftWeight == rightWeight) && (x[0] == 1 && n[0] == 0) && (x[1] == 0) {
			rl.DrawText("CLEAR",100,50,50,rl.WHITE)
		} 
		rl.EndDrawing()
	}
	rl.CloseWindow()
}