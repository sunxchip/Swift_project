//
//  TaskViewModel.swift
//  TaskManager
//
//  Created by 선하 on 9/30/25.
//

import Foundation

//테스크를 리스트 형으로 들고와라는 클래스
class TaskViewModel : ObservableObject {
    //@Published : 깂이 변경 되면 뷰에 자동으로 알려주는 역할
    // 뷰는 변경사항을 감지하고 자동으로 새로 그림
    @Published var tasks : [Task] = []

    
    //$0 => 첫번째 파라미터 단축 표현
    //task 배열의 각 개별 요소를 의미함
    var completedCount : Int {
        tasks.filter{ $0.isCompleted }.count
    }
    
    var totalCount : Int { tasks.count }
    
    func addTask(title:String, priority:Task.Priority) {
        let newTask = Task(title: title, isCompleted: false, priority: priority)
        
        
    }
    
    func toogleTaskCompletion(_ task:Task) {
        if let index = tasks.firstIndex(where: {$0.id == task.id}){
            tasks [index].isCompleted.toggle()
        }
    }
    
    func loadSampleData() {
        tasks = [
            Task(title: "SwiftUI 복습하기", isCompleted: false, priority: .high),
            Task(title: "남해가기", isCompleted: true, priority: .medium),
            Task(title: "돌고래랑 악수하기", isCompleted: false, priority: .medium),
            Task(title: "동동이랑 산책하기", isCompleted: true, priority: .low),
        ]
    }
}

