import Foundation

func solution(_ food:[Int]) -> String {
    
    var foodArr: [Int] = []
        
    for(index, fd) in food.enumerated() {

        let count = fd / 2

        for _ in 0..<count {
            foodArr.append(index)
        }

    }

    let result = (foodArr + [0] + foodArr.reversed())
        .map { String($0) }
        .joined()

    return result
    
}