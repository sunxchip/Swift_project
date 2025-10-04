import SwiftUI

/// 액션 버튼 컴포넌트
struct ActionButtons: View {
    let gameResult: String
    let playAgain: () -> Void
    let resetGame: () -> Void

    var body: some View {
        HStack(spacing: 20) {
            Button(action: playAgain) {
                Label("다시 하기", systemImage: "arrow.clockwise")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(Color.green)
                    .cornerRadius(25)
            }
            .opacity(gameResult.isEmpty ? 0.5 : 1.0)
            .disabled(gameResult.isEmpty)

            Button(action: resetGame) {
                Label("초기화", systemImage: "trash")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(Color.red)
                    .cornerRadius(25)
            }
        }
        .padding(.bottom)
    }
}
