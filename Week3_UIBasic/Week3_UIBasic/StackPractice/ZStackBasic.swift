
import SwiftUI

struct ZStackBasic: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 30)
                .fill(
                    LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                ).frame(width: 300, height: 200)
            
            Circle()
                .fill(Color.white.opacity(0.3))
                .frame(width: 150, height: 150)
            
            VStack {
                Image(systemName: "star.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.yellow)
                
                Text("**Premium**")
                    .font(.title)
                    .foregroundStyle(.white)
            }
        }
    }
}

#Preview {
    ZStackBasic()
}
