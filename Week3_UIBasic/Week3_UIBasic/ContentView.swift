
import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack{
            ScrollView{
                HStack{
                    Text("기본 컴포넌트")
                    NavigationLink("텍스트"){
                        TextExampleView()
                    }.buttonStyle(.borderedProminent)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
