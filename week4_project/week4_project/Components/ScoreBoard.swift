import SwiftUI

/// 점수판 컴포넌트
struct ScoreBoard: View {
    let playerScore: Int
    let computerScore: Int
    let isGamePlaying: Bool
    let showAnimation: Bool
    let gameResult: String

    var body: some View {
        HStack(spacing: 40) {
            // 플레이어 점수
            ScoreCard(
                icon: "person.fill",
                label: "플레이어",
                score: playerScore,
                iconColor: .blue,
                isWinning: playerScore > computerScore,
                shouldAnimate: showAnimation && gameResult.contains("승리")
            )

            // VS 텍스트
            Text("VS")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.red)
                .scaleEffect(isGamePlaying ? 1.2 : 1.0)
                .animation(
                    isGamePlaying ?
                        .easeInOut(duration: 0.5).repeatWhile(isGamePlaying) :
                        .default,
                    value: isGamePlaying
                )

            // 컴퓨터 점수
            ScoreCard(
                icon: "desktopcomputer",
                label: "컴퓨터",
                score: computerScore,
                iconColor: .red,
                isWinning: computerScore > playerScore,
                shouldAnimate: showAnimation && gameResult.contains("패배")
            )
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.gray.opacity(0.1))
                .shadow(radius: 5)
        )
        .padding(.horizontal)
    }
}

/// 점수 카드 컴포넌트
struct ScoreCard: View {
    let icon: String
    let label: String
    let score: Int
    let iconColor: Color
    let isWinning: Bool
    let shouldAnimate: Bool

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(iconColor)

            Text(label)
                .font(.headline)
                .foregroundColor(.gray)

            Text("\(score)")
                .font(.system(size: 48))
                .fontWeight(.bold)
                .foregroundColor(isWinning ? .green : .primary)
                .scaleEffect(shouldAnimate ? 1.2 : 1.0)
                .animation(.spring(), value: shouldAnimate)
        }
        .frame(width: 120)
    }
}
