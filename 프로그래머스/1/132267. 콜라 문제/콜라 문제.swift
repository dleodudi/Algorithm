import Foundation

func solution(_ a:Int, _ b:Int, _ n:Int) -> Int {
    
    var empty: Int = n
        
    var result: Int = 0

    while empty >= a {

        let cola = (empty / a) * b

        empty = (empty % a) + cola

        result += cola

    }

    return result
    
}