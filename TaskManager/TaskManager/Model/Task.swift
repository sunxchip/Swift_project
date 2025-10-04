import Foundation
import SwiftUI

struct Task : Identifiable{
    
    let id = UUID()
    
    var title: String
    var isCompleted: Bool
    var priority: Priority
    
    //enum = 열거형 , 빨주노초를 열거형으로 정의를 하면 이름 처럼 쓸 수 있음
    enum Priority: String, CaseIterable{
        case low = "Low"
        case medium = "Medium"
        case high = "High"
        
        var color: Color{
            switch self{
            case .low: return .gray
            case .medium: return .blue
            case .high: return .red
            }
        }
    }
    
    
}
