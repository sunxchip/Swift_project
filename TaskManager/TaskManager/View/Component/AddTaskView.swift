//
//  AddTaskView.swift
//  TaskManager
//
//  Created by 선하 on 9/30/25.
//

import SwiftUI

struct AddTaskView: View {
    
    @ObservedObject var viewModel: TaskViewModel
    @Environment(\.dismiss) var dismiss
    
    @State private var title = ""
    @State private var priority : Task.Priority = .medium
    
    
    var body: some View {
        NavigationView{
            Form{
                TextField("Task Title", text: $title)
                
                Picker("Prioiry", selection: $priority){
                    ForEach(Task.Priority.allCases, id: \.self){
                        priority in
                        Text(priority.rawValue).tag(priority)
                    }
                }.pickerStyle(SegmentedPickerStyle())
            }.navigationTitle("NewTask")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar{
                    
                    ToolbarItem(placement: .navigationBarLeading){
                        Button("Calcel"){ dismiss()}
                        
                    }
                    ToolbarItem(placement: .navigationBarTrailing){
                        Button("Add"){
                            viewModel.addTask(title: title, priority: priority)
                            dismiss()}
                        
                    }
                }
        }
    }
    
}
