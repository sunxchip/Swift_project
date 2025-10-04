//
//  TaskRowView.swift
//  TaskManager
//
//  Created by 선하 on 9/30/25.
//

import SwiftUI

struct TaskRowView: View {
    
    let task: Task
    
    @ObservedObject var viewModel: TaskViewModel
    
    var body: some View {
        HStack{
            Button(action:{
                viewModel.toogleTaskCompletion(task)
            }){
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(task.isCompleted ? .green : .gray)
            }
            //Task 제목
            Text(task.title)
                .strikethrough(task.isCompleted)
                .foregroundStyle(task.isCompleted ? .gray: .primary)
            Spacer()
            //우선순위 배치
            Text(task.priority.rawValue)
                .font(.caption)
                .padding(.horizontal,8)
                .padding(.vertical,2)
                .background(task.priority.color.opacity(0.2))
                .foregroundStyle(task.priority.color)
                .cornerRadius(4)
            
        }
        .padding(.vertical,4)
    }
}

