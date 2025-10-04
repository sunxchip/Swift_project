//
//  ContentView.swift
//  TaskManager
//
//  Created by 선하 on 9/30/25.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = TaskViewModel()
    
    @State private var showingAddTask : Bool = false
    
    var body: some View {
        NavigationView{
            VStack{
                //상단 통계
                HeaderView(viewModel: viewModel)
                
                //Task list
                List{
                    ForEach(viewModel.tasks){ task in
                        TaskRowView(task: task,
                                    viewModel: viewModel)}
                }
                
            }.navigationTitle("Task Manager")
                .toolbar{
                    ToolbarItem(placement: .navigationBarLeading){
                        Button(action: {
                            viewModel.loadSampleData()
                        }){
                            Image(systemName: "arrow.clockwise")
                        }
                    }
                    
                    ToolbarItem(placement: .navigationBarTrailing){
                        Button(action: {
                            showingAddTask = true
                        }){
                            Image(systemName: "plus")
                        }
                    }
                }
                .sheet(isPresented: $showingAddTask){
                    AddTaskView(viewModel: viewModel)
                }
        }
    }
}

#Preview {
    ContentView()
}
