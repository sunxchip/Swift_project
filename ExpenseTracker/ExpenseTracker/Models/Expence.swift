import Foundation
import SwiftUICore

//Foreach에서 고유 식별을 위해 상속
struct Expense : Identifiable{
    let id = UUID() //고유 식별자 자동 생성
    var title : String
    var amount : Double
    var date : Date
    var isPaid : Bool = false //고정 여부
    var category : Category
    
    //카테고리 열거형
    //CaseIterable --> 모든 케이스를 배열로 접근 가능
    enum Category : String, CaseIterable{
        case food = "식비"
        case transport = "교통"
        case shopping = "쇼핑"
        case entertainment = "여가"
        
        
        //SF 심볼 아이콘
        var icon : String {
            switch self{
            case .food : return "fork.knife"
            case .transport : return "car.fill"
            case .shopping : return "cart.fill"
            case .entertainment : return "gamecontroller.fill"
            }
        }
        
        //카테고리별 색상
        var color : Color {
            switch self{
            case .food : return .orange
            case .transport : return .blue
            case .shopping : return .purple
            case .entertainment : return .pink
            }
        }
    }
}

