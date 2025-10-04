import SwiftUI

struct TextExampleView: View {
    var body: some View {
        VStack(spacing:20){ //버티컬하게 스택을 쌓아가는 레이아웃형태
            Text("SwiftUI")
                .font(.title)
                .fontWeight(.bold)
                .foregroundStyle(.blue)
            
            Text("이것은 매우 긴 텍스트다!!! 이것은 매우 긴 텍스트다!!! 이것은 매우 긴 텍스트다!!! 이것은 매우 긴 텍스트다!!!")
                .lineLimit(2)
                .truncationMode(.tail)
                .multilineTextAlignment(.center)
            
            
            Text ("Hello. ") +
            Text ("SwiftUI")
                .foregroundStyle(.red)
                .bold() +
            Text("!")
            
            Text("접근성을 위한 동적 텍스트")
                .font(.body)
                .dynamicTypeSize(.large ... .xxLarge)
            
            Text("**Bold** *italic*")
            
            Text(Date.now, style:  .date)
            Text(Date.now, style: .time)
            Text(Date.now ... Date.now.addingTimeInterval(3600))
            
        }
    }
}

#Preview {
    TextExampleView()
}
