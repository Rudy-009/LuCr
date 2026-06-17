//
//  Lumi_CrewApp.swift
//  Lumi Crew
//
//  Created by Seungjun Lee on 6/17/26.
//

import SwiftUI

@main
struct Lumi_CrewApp: App {
    @State private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(appState)
                .preferredColorScheme(.dark)
        }
    }
}
