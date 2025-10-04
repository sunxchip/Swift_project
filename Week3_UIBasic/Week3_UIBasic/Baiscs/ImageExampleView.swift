//
//  ImageExampleView.swift
//  Week3_UIBasic
//
//  Created by 선하 on 9/16/25.
//

import SwiftUI

struct ImageExampleView: View {
    var body: some View {
        VStack{
            HStack{
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                Image(systemName: "heart.fill")
                    .foregroundColor(.red)
                    .font(.system(size : 30))
                
                Image(systemName: "bell.badge").symbolRenderingMode(.multicolor).font(.largeTitle)
                

            }
            HStack{
                Image("landscape").resizable().scaledToFit()
                    .frame(width: 80,height:70)
                
                Image("landscape").resizable().scaledToFill()
                    .frame(width: 140,height:100)
                    .blur(radius: 2)
                    .opacity(0.8)
                
                }
            AsyncImage(url:URL (string:"https://images.unsplash.com/photo-1641230285232-95fd25d6286d?q=80&w=1587&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D")){
                phase in switch phase {
                case .empty:
                    ProgressView()
            
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                case .failure(_):
                    Image(systemName: "photo")
                        .foregroundColor(.gray)
                default:
                    EmptyView()
                }
            }
        }
    }
}

#Preview {
    ImageExampleView()
}
