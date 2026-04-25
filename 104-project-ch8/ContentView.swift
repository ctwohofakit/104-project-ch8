//
//  ContentView.swift
//  104-project-ch8
//
//  Created by Kit Sitou on 4/18/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
                .foregroundStyle(Color("Accent"))
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
