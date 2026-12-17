import Foundation

func solution(_ cards1:[String], _ cards2:[String], _ goal:[String]) -> String {
    
    var deck1 = cards1
    var deck2 = cards2

    for word in goal {

        if deck1.first == word {
            deck1.removeFirst()
        } else if deck2.first == word {
            deck2.removeFirst()
        } else {
            return "No"
        }

    }

    return "Yes"
    
}