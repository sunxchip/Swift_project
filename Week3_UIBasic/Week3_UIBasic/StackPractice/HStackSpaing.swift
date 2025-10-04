
import SwiftUI

struct HStackSpaing: View {
    @State private var spacing: Double = 10
    var body: some View {
        HStack(spacing: spacing) {
                        ForEach(0..<4) { index in
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.blue)
                                .frame(width: 60, height: 60)
                                .overlay(
                                    Text("\(index + 1)")
                                        .foregroundColor(.white)
                                        .bold()
                                )
                        }
                    }
                    
                    // Slider로 spacing 조절
                    Slider(value: $spacing, in: 0...50)
                        .padding()
    }
}

#Preview {
    HStackSpaing()
}
