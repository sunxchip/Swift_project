import SwiftUI

/// 게임 타이틀 컴포넌트
struct GameTitle: View {
    var body: some View {
        HStack {
            Image(systemName: "gamecontroller.fill")
                .font(.largeTitle)
                .foregroundColor(.blue)

            Text("가위바위보 배틀")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.blue)
        }
        .padding(.top)
    }
}
