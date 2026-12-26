import Foundation

func solution(_ ingredient:[Int]) -> Int {
    
    var stack: [Int] = []
    var result = 0

    for item in ingredient {

        stack.append(item)

        if stack.count >= 4 {

            let last = stack.count - 1

            if stack[last - 3] == 1 &&
               stack[last - 2] == 2 &&
               stack[last - 1] == 3 &&
               stack[last] == 1 {

                stack.removeLast(4)
                result += 1
            }
        }
    }

    return result
    
}