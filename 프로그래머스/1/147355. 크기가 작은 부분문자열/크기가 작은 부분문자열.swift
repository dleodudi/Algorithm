import Foundation

func solution(_ t:String, _ p:String) -> Int {

    let tArr = Array(t)
    let pCount = p.count
    let pNum = Int(p)!

    var result = 0

    for i in 0...(tArr.count - pCount) {

        let sub = String(tArr[i..<(i + pCount)])

        if Int(sub)! <= pNum {
            result += 1
        }

    }

    return result
    
}