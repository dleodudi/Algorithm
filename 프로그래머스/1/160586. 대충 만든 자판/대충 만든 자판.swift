import Foundation

func solution(_ keymap:[String], _ targets:[String]) -> [Int] {

    var keyDict: [Character: Int] = [:]
    var result: [Int] = []

    for key in keymap {
        for (index, char) in key.enumerated() {

            let count = index + 1

            if let previousCount = keyDict[char] {
                keyDict[char] = min(previousCount, count)
            } else {
                keyDict[char] = count
            }

        }
    }

    for target in targets {

        var value = 0

        for char in target {

            if let count = keyDict[char] {
                value += count
            } else {
                value = -1
                break
            }

        }

        result.append(value)
    }

    return result
    
}