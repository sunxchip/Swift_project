import SwiftUI

//  Main View
struct ContentView: View {
    // State Properties
    @State private var playerChoice = ""
    @State private var computerChoice = ""
    @State private var gameResult = ""
    @State private var playerScore = 0
    @State private var computerScore = 0
    @State private var isGamePlaying = false
    @State private var winStreak = 0
    @State private var totalGames = 0
    @State private var showAnimation = false

    let choices = ["✊", "✌️", "✋"]
    let choiceNames = ["✊": "바위", "✌️": "가위", "✋": "보"]

    var winRate: String {
        if totalGames == 0 { return "0%" }
        let rate = Double(playerScore) / Double(totalGames) * 100
        return String(format: "%.1f%%", rate)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // 타이틀
                GameTitle()

                // 통계 정보
                StatsSection(
                    winRate: winRate,
                    winStreak: winStreak,
                    totalGames: totalGames
                )

                // 점수판
                ScoreBoard(
                    playerScore: playerScore,
                    computerScore: computerScore,
                    isGamePlaying: isGamePlaying,
                    showAnimation: showAnimation,
                    gameResult: gameResult
                )

                // 게임 영역
                GameArea(
                    computerChoice: computerChoice,
                    playerChoice: playerChoice,
                    choiceNames: choiceNames,
                    isGamePlaying: isGamePlaying
                )

                // 선택 버튼들
                ChoiceButtonsSection(
                    choices: choices,
                    choiceNames: choiceNames,
                    playerChoice: playerChoice,
                    isGamePlaying: isGamePlaying,
                    action: playGame(with:) // ← 멤버함수 참조
                )

                // 결과 메시지
                if !gameResult.isEmpty {
                    ResultMessage(
                        result: gameResult,
                        winStreak: winStreak,
                        showAnimation: showAnimation
                    )
                }

                // 액션 버튼들
                ActionButtons(
                    gameResult: gameResult,
                    playAgain: playAgain,
                    resetGame: resetGame
                )
            }
        }
    }

    // Game Functions
    func playGame(with choice: String) {
        isGamePlaying = true
        showAnimation = false
        playerChoice = choice
        computerChoice = "🤔"

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
            let randomIndex = Int.random(in: 0...2)
            computerChoice = choices[randomIndex]
            determineWinner()
            isGamePlaying = false
            showAnimation = true
            totalGames += 1
        }
    }

    func determineWinner() {
        if playerChoice == computerChoice {
            gameResult = "비겼습니다! 🤝"
            winStreak = 0
        } else if (playerChoice == "✊" && computerChoice == "✌️") ||
                  (playerChoice == "✌️" && computerChoice == "✋") ||
                  (playerChoice == "✋" && computerChoice == "✊") {
            gameResult = "승리! 🎉"
            playerScore += 1
            winStreak += 1
        } else {
            gameResult = "패배... 😢"
            computerScore += 1
            winStreak = 0
        }
    }

    func playAgain() {
        playerChoice = ""
        computerChoice = ""
        gameResult = ""
        showAnimation = false
    }

    func resetGame() {
        playerChoice = ""
        computerChoice = ""
        gameResult = ""
        playerScore = 0
        computerScore = 0
        winStreak = 0
        totalGames = 0
        isGamePlaying = false
        showAnimation = false
    }
}

#Preview {
    ContentView()
}
