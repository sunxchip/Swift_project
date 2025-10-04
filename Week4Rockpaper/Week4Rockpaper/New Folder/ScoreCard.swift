//
//  ScoreCard.swift
//  Week4Rockpaper
//
//  Created by 선하 on 9/23/25.
//

import SwiftUI

struct ScoreCard: View {
    
    let icon : String
    let label : String
    let score : Int
    let isWinning : Bool
    let shouldAnimate : Bool

    var body: some View {
        VStack(spacing:10){
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
            
            Text(label)
                .font(.title2)
                .foregroundColor(.gray)
            
            Text("\(score)")
                .font(.system(size:48))
                .fontWeight(.bold)
                .foregroundColor(isWinning ? .green:.primary)
                .scaleEffect(shouldAnimate ? 1.2 :1.0)
                .animation(.spring(),value:
                            shouldAnimate) <#T##(PlaceholderContentView<View>) -> View#>)
        }
        .frame(width: 100)
    }
}

#Preview {
    ScoreCard()
}
