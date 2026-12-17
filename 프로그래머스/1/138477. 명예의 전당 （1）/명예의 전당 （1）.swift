import Foundation

func solution(_ k:Int, _ score:[Int]) -> [Int] {
    
    var kScore: [Int] = []
    var minSore: [Int] = []

    for i in 0..<score.count {

        kScore.append(score[i])

        if kScore.count > k {
            let minValue = kScore.min()!
            let index = kScore.firstIndex(of: minValue)!

            kScore.remove(at: index)
        }

        minSore.append(kScore.min()!)

    }

    return minSore
    
}