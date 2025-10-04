func practiveCollection() {
    //배열 , 리스트 , 딕셔너리 , 튜플 ...
    
    //배열 선언 1 타입 먕시 , 빈 배열
    var emetyArray : [Int] = []
    
    //배열 선언 2 생성자 초기화
    var emptyArray2 = [Int]()
    
    //제네릭 문법 ( 어떤 자료형이든 들어갈 수 있음 )
    var emptyArray3 : Array<String> = []
    
    //배열 초기화
    var fruits = ["apple" , "banana", "orange"]
    var scores:[Int] = [11, 22, 33]
    
    
    //반복 채우기로 생성
    let counting = Array(repeating: 0, count: 5)
    
    //딕셔너리 선언 및 초기화
    var emptyDict1 : [String:Int] = [:]
    var emptyDict2 : Dictionary <String, Double>
    
    //초깃값 지정
    var studentScores: [String : Int] = [ "tom": 50 ,
        "jerry" : 25
    ]
    
    let score1 = studentScores ["tom"]
    studentScores["tom"] = 100
    
    let oldValue = studentScores.updateValue(77, forKey: "jerry")
    
    print ("before : \(oldValue ?? 0)") //25
    
    studentScores["tom"] = nil //null값
    
    for (name, score) in studentScores{
        //키와 값 매핑
        
    }
    
    for name in studentScores.keys{
        
    }
    
    for score in studentScores.values{
        
    }
    
    
    
    
    
    
    
    
    
}
