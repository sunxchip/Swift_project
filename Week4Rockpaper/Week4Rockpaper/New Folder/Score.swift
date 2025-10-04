//
//  Score.swift
//  Week4Rockpaper
//
//  Created by 선하 on 9/23/25.
//

import SwiftUI


struct Score: View {
    
    let playerScore:Int
    let computerScore:Int
    
    var body: some View {
        HStack(spacing:40){
            ScoreCard(icon: "person.fill", label: "플레이어", score: palyerscore,iconColor:.blue isWinning: <#T##Bool#>, shouldAnimate: <#T##Bool#>)
            
            Text(" VS ")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.red)
            
            VStack(spacing:10){
                Image(systemName: "desktopcomputer")
                    .font(.title2)
                    .foregroundColor(.red)
                
                Text("컴퓨터")
                    .font(.title2)
                    .foregroundColor(.gray)
                
                Text("\(computerScore)")
                    .font(.system(size:48))
                    .fontWeight(.bold)
                
            }
            .frame(width: 100)
            
        }.background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.gray.opacity(0.1))
            
        )
        .padding()
        .frame(maxWidth:.infinity)
        .padding(.horizontal)
        
        
        
    }
    }
}

#Preview {
    Score()
}
