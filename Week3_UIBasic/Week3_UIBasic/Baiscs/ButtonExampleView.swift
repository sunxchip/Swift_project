//
//  ButtonExampleView.swift
//  Week3_UIBasic
//
//  Created by 선하 on 9/16/25.
//

import SwiftUI

struct ButtonExampleView: View {
    @State private var counter = 0
    @State private var isPressed = false
    var body: some View {
        VStack{
            Button("기본버튼"){
                print("버튼 탭 됨!")
            }
            
            Button(action: {
                counter += 1
            }){
                HStack{
                    Image(systemName: "plus.circle.fill")
                    Text("카운터: \(counter)")
                    
                }.padding()
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .clipShape(.rect(cornerRadius: 10))
            }
            Button("Plain"){}.buttonStyle(.plain)
            Button("borderd"){}.buttonStyle(.bordered)
            Button("prominent"){}.buttonStyle(.borderedProminent)
            Button("borderless"){}.buttonStyle(.borderless)
            
            Button(action: {
                isPressed.toggle()
            }){
                Label(isPressed ? "ON" : "OFF", systemImage: isPressed ?
                      "checkmark.circie.fill" : "circle").frame(width: 120,height: 40)
                    .background(isPressed ? Color.green : Color.red)
                    .foregroundStyle(.white)
            }
        }
    }
}

#Preview {
    ButtonExampleView()
}
