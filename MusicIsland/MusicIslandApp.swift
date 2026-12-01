//
//  MusicIslandApp.swift
//  MusicIsland
//
//  Created by Петя on 30.11.2026.
//

import SwiftUI

@main
struct MusicIslandApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    private var panel: MusicIslandPanel?

    func applicationDidFinishLaunching(_ notification: Notification) {
        let newPanel = MusicIslandPanel()
        newPanel.positionAtTopCenter()
        newPanel.orderFrontRegardless()
        self.panel = newPanel
    }
}
