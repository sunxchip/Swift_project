//
//  HeaderView.swift
//  ExpenseTracker
//
//  Created by 선하 on 10/14/25.
//

import SwiftUI

struct HeaderView: View {
    @ObservedObject var viewModel : ExpenseViewModel
    
    var body: some View {
        VStack(spacing:12){
            HStack{
                Text("총지출")
                    .font(.headline)
                
                Text("\(Int(viewModel.totalAmount))")
                    .font(.title2)
                    .fontWeight(.bold)
            }
            .padding()
        }
    }
}

#Preview {
    HeaderView(viewModel: ExpenseViewModel())
}
