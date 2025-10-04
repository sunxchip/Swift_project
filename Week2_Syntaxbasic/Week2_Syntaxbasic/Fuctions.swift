//파라미터 있는 함수
func greet(name: String){
    print("Hello,\(name)")
}
//greet

// 반환값이 있는 함수
func square(number: Int) -> Int{
    return number * number
}
//여러값 반환 ex . 배열
func calculateStatistics(scores : [Int]) -> (min : Int, max : Int , sum : Int){
    var min = scores[0]
    var max = scores[0]
    var sum = 0
    
    for score in scores {
        if score < min {
            min = score
        }
        if score > max {
            max = score
        }
        sum += score
    }
    return (min, max , sum )
}

let statistics = calculateStatistics(scores: [4,3,20,3,11])

//print(statistics.min)
//
//statistics.max
//static statistics.sum

//옵셔널 반환 타입

func findIndex(of value : String, in array:[String]) -> Int? {
    for(index , element)in
        array.enumerated(){
        if element == value{
            return index
        }
    }
    return nil
}

func addTowInts(_ a: Int, _ b : Int)-> Int {
    a + b
}

//addTowInts(4,6) //10

//가변 개수 파라미터 파이썬에서 갯수가 정해지지 않은 그 형태의 함수
//Python *ages 와 비슷한 방식
func calculateAverage(numbers : Double ...)->Double {
    guard !numbers.isEmpty else {
        return 0
    }
    let total = numbers.reduce(0,
    +)
    return total / Double (numbers.count)
}

//호출 방법
//calculateAverage(numbers: 1,2,3,4,5)
