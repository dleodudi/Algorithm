import Foundation

func solution(_ s:String, _ skip:String, _ index:Int) -> String {
    
    let sArr = Array(s)
    var skipAscii: [Int] = []

    var result: [Character] = []

    for s in skip {

        skipAscii.append(Int(s.asciiValue!))

    }

    for s in sArr {

        var toSecretAscii = Int(s.asciiValue!)
        var moveCount = 0

        while moveCount < index {

            toSecretAscii += 1

            if toSecretAscii > 122 {
                toSecretAscii = 97
            }

            if !skipAscii.contains(toSecretAscii) {
                moveCount += 1
            }

        }

        result.append(Character(UnicodeScalar(toSecretAscii)!))

    }

    return String(result)
    
}