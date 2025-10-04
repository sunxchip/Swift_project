//
//  ContentView.swift
//  Week4Rockpaper
//
//  Created by 선하 on 9/23/25.
//

import SwiftUI

struct ContentView: View {
    //state변수
    @State private var playerChoice = ""
    @State private var computerChoice = ""
    @State private var gameChoice = ""
    @State private var playerScore = "0"
    @State private var computerScore = "0"
    
    let choices = ["👊","✌️","✋"]
    let choiceName = ["👊":"바위","✌️":"가위","✋":"보"]
    
    var body: some View {
        ScrollView{
            VStack(spacing:25){
                //타이틀
                gameTitle()
                //점수판
                Score()
            
            //컴퓨터 선택
            VStack(spacing:20){
                Text("컴퓨터의 선택")
                    .font(.headline)
                    .foregroundColor(.gray)
                
                ZStack{
                    RoundedRectangle(cornerRadius: 25)
                        .fill(
                            LinearGradient(colors: [Color.blue.opacity(0.1),Color.purple.opacity(0.1)], startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                        .frame(width: 160, height: 160)
                    
                    Text(computerChoice.isEmpty ? "?" : computerChoice)
                        .font(.system(size:90))
                    
                    if !playerChoice.isEmpty{
                        HStack{
                            Text("나의 선택: ")
                                .font(.title3)
                                .foregroundColor(.gray)
                            
                            Text("\(playerChoice)\(choiceName[playerChoice] ?? "") ")
                                .font(.title3)
                                .foregroundColor(.gray)
                        }
                    }
                }
                VStack(spacing:15){
                    Text("선택하세요!")
                        .font(.headline)
                        .foregroundColor(.gray)
                    HStack(spacing:20){
                        ForEach(choices, id:\.self) {
                            choice in Button(action: {
                                print("선택 : \(choice)")
                            }){
                                VStack(spacing: 5) {
                                    Text (choice)
                                        .font(.system(size:60))
                                    Text(choiceName[choice] ?? "")
                                        .font(.caption)
                                        .fontWeight(.semibold)
                                }
                                .frame(width: 110, height: 110)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(Color.yellow.opacity(0.2))
                                        .shadow(radius: 2)
                                    
                                )
                            }
                        }
                    }
                
                    }
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
