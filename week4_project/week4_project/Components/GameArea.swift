import SwiftUI

/// 게임 영역 컴포넌트
struct GameArea: View {
    let computerChoice: String
    let playerChoice: String
    let choiceNames: [String: String]
    let isGamePlaying: Bool

    var body: some View {
        VStack(spacing: 20) {
            Text("컴퓨터의 선택")
                .font(.headline)
                .foregroundColor(.gray)

            ZStack {
                RoundedRectangle(cornerRadius: 25)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 160, height: 160)

                Text(computerChoice.isEmpty ? "?" : computerChoice)
                    .font(.system(size: 90))
                    .rotationEffect(.degrees(isGamePlaying ? 360 : 0))
                    .animation(.linear(duration: 0.5), value: isGamePlaying)
            }

            if !playerChoice.isEmpty {
                HStack {
                    Text("나의 선택:")
                        .font(.title3)
                        .foregroundColor(.gray)
                    Text("\(playerChoice) \(choiceNames[playerChoice] ?? "")")
                        .font(.title2)
                        .fontWeight(.semibold)
                }
            }
        }
    }
}
