import Foundation

func solution(_ name:[String], _ yearning:[Int], _ photo:[[String]]) -> [Int] {
    
    var dict: [String: Int] = [:]
        
        var result: [Int]  = []
        
        for i in 0..<yearning.count {
            
            dict[name[i]] = yearning[i]
            
        }
        
        for i in 0..<photo.count {
            
            var sum = 0
            
            for j in 0..<photo[i].count {
                
                sum += dict[photo[i][j]] ?? 0
                
            }
            
            result.append(sum)
            
        }
        
        return result
    
}