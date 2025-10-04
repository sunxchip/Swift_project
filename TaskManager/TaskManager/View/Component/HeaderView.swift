//
//  HeaderView.swift
//  TaskManager
//
//  Created by 선하 on 9/30/25.
//

import SwiftUI

struct HeaderView: View {
    //이미 생성된 뷰모델 전달 받아 관찰만..
   @ObservedObject var viewModel: TaskViewModel
    
    var body: some View {
        HStack{
            VStack{
                Text("tasks")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("\(viewModel.completedCount)/\(viewModel.totalCount)")
                    .bold()
                    .font(.title2)
            }
            Spacer()
            //진행률 표시
            if viewModel.totalCount > 0 {
                ProgressView(value: Double(viewModel.completedCount),total: Double(viewModel.totalCount))
                    .frame(width: 150)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        
    }
}
