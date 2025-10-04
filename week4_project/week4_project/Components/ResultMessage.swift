import SwiftUI

/// 결과 메시지 컴포넌트
struct ResultMessage: View {
    let result: String
    let winStreak: Int
    let showAnimation: Bool

    var body: some View {
        VStack(spacing: 10) {
            Text(result)
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(
                    result.contains("승리") ? .green :
                    result.contains("패배") ? .red : .orange
                )

            if winStreak > 1 && result.contains("승리") {
                Text("\(winStreak)연승 중! 🔥")
                    .font(.headline)
                    .foregroundColor(.orange)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.gray.opacity(0.1))
        )
        .padding(.horizontal)
        .scaleEffect(showAnimation ? 1.05 : 1.0)
        .animation(.spring(), value: showAnimation)
    }
}
