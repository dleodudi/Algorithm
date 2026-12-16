import Foundation

func solution(_ s:String) -> [Int] {
    
    var result: [Int] = []
        
    let sCharArr = Array(s)

    var history: [Character: Int] = [:]

    for(index, char) in sCharArr.enumerated() {

        if let previousIndex = history[char] {
            result.append(index - previousIndex)
        } else {
            result.append(-1)
        }

        history[char] = index

    }

    return result
    
}