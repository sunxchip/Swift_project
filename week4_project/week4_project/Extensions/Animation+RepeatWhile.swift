import SwiftUI

//  Animation Extension
extension Animation {
    func repeatWhile(_ condition: Bool) -> Animation {
        condition ? self.repeatForever(autoreverses: true) : .default
    }
}
