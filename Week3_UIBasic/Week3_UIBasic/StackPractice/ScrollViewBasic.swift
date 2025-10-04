import SwiftUI

struct ScrollViewBasic: View {
    var body: some View {
        //수직 스크롤 (기본값)
        ScrollView {
            VStack {
                ForEach(1...20, id: \.self){index in
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.blue.opacity(Double(index)/20))
                        .frame(height: 100)
                        .overlay(
                            Text("항목 \(index + 1)")
                                .foregroundColor(.white)
                                .bold()
                        )
                }
            }
        }
    }
}

#Preview {
    ScrollViewBasic()
}
