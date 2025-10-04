//
//  ContentView.swift
//  MyFirstApp
//
//  Created by 선하 on 9/9/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
