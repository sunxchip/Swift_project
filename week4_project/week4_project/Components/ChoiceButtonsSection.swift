import SwiftUI

/// 선택 버튼 섹션 컴포넌트
struct ChoiceButtonsSection: View {
    let choices: [String]
    let choiceNames: [String: String]
    let playerChoice: String
    let isGamePlaying: Bool
    let action: (String) -> Void

    var body: some View {
        VStack(spacing: 15) {
            Text(isGamePlaying ? "잠시만..." : "선택하세요!")
                .font(.headline)
                .foregroundColor(.gray)

            HStack(spacing: 20) {
                ForEach(choices, id: \.self) { choice in
                    ChoiceButton(
                        choice: choice,
                        name: choiceNames[choice] ?? "",
                        isSelected: playerChoice == choice,
                        isDisabled: isGamePlaying,
                        action: { action(choice) }
                    )
                }
            }
        }
    }
}

/// 선택 버튼 컴포넌트
struct ChoiceButton: View {
    let choice: String
    let name: String
    let isSelected: Bool
    let isDisabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 5) {
                Text(choice)
                    .font(.system(size: 60))

                Text(name)
                    .font(.caption)
                    .fontWeight(.semibold)
            }
            .frame(width: 110, height: 110)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        isSelected ?
                        Color.green.opacity(0.3) :
                        Color.yellow.opacity(0.2)
                    )
                    .shadow(radius: isSelected ? 5 : 2)
            )
            .scaleEffect(isSelected ? 1.1 : 1.0)
        }
        .disabled(isDisabled)
    }
}
