import Foundation

func solution(_ s:String) -> Int {
    
    var firstChar: Character? = nil
    var sameCount = 0
    var differentCount = 0
    var result = 0

    for char in s {

        // 기준 문자 없을 때
        if firstChar == nil {
            firstChar = char
        }

        // 기준 문자와 현재 문자가 같을때
        if firstChar == char {
            sameCount += 1
        } else {
            differentCount += 1
        }

        // 문자열 분리 및 초기화
        if sameCount == differentCount{
            result += 1

            firstChar = nil
            sameCount = 0
            differentCount = 0
        }

    }

    if firstChar != nil {
        result += 1
    }

    return result
    
}