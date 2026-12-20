import Foundation

func solution(_ n:Int, _ m:Int, _ section:[Int]) -> Int {
    
    var paintedEnd = 0
    var count = 0

    for position in section {

        if position > paintedEnd {

            paintedEnd = position + m - 1
            count += 1

        }

    }

    return count
    
}