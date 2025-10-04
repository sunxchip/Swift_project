func practiceVariable(){
    //상수 (불변이란 뜻, 한번 지정하면 수정 불가)
    let maxLoginAttempt = 3 //최대 로그인 횟수 (변경 불가)
    let pi = 3.141592
    
    
    //변수
    var userScore = 0
    var isLoggedin = false
    
    print(type(of: userScore))
    print(type(of: isLoggedin))
    
    let explictDouble: Double = 70
    let explictfloat: Float = 3.16
    var explicitInt32 : Int32 = 100
    var explicitUInt : UInt = 25
    
    //타입 안전성(type Casting) 보장
    
    var intValue = 30
    //intValue = 33.2
    
    
    //문자열
    //python f-string과 비슷
    let name = "김철수"
    let age = 24
    let gpa = 4.5
    
    //f"{name}
    let message = "\(name)님은 \(age)세 이고 학점은\(gpa)입니다."
    print (message)
    
    //표현식 가능
    let mathResult = "10+20 = \(10+20)"
    
    //포멧 출력
    let formattedGPA = String(format :"학점 %.2f",gpa)
    
    //타입 병칭(Type Alias)
    //복잡한 타입에 별칭을 붙여 가독성 향상
    
    typealias StudentID = String
    typealias Score = Int
    typealias GradePoint = Double
    
    let myID : StudentID = "20230747"
    let myScore : Score = 100
    let myGPA : GradePoint = 4.5
    
}
