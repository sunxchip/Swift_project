
import SwiftUI

struct gameTitle: View {
    var body: some View {
        HStack{
            Image(systemName: "gamecontroller.fill")
                .font(.largeTitle)
                .foregroundColor(.blue)
            Text("가위바위보 배틀")
                .font(.largeTitle)
                .foregroundColor(.blue)
                .fontWeight(.bold)
    }
}

#Preview {
    gameTitle()
}
