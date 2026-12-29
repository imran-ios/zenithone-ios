//
//  ContentView.swift
//  ZenithOne
//
//  Created by Md Imran Ali on 29/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        Text("Welcome to ZenithOne")
            .font(.appTitle)
            .foregroundStyle(Color.textPrimary)

        PrimaryButton(title: "Login with Face ID") { /*viewModel.login() */}
    }
}

#Preview {
    ContentView()
}
