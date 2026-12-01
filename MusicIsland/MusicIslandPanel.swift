//
//  MusicIslandPanel.swift
//  MusicIsland
//
//  Created by Петя on 01.12.2026.
//

import AppKit
import SwiftUI

class MusicIslandPanel: NSPanel{
    init(){
        super.init(
            contentRect: NSRect(x: 0, y: 0, width: 360, height: 120),
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
            
        )
        isFloatingPanel = true
        level = .statusBar + 1
        isOpaque = false
        backgroundColor = .clear
        hasShadow = false
        isMovableByWindowBackground = true
        
        
        let hostingView = NSHostingView(rootView: ContentView())
        contentView = hostingView
        
    }
    
    func positionAtTopCenter() {
        guard let screen = NSScreen.main ?? NSScreen.screens.first else { return }
        
        let x = screen.frame.midX - (frame.width / 2)
        
        let y = screen.frame.maxY - frame.height - 6
        
        setFrameOrigin(NSPoint(x: x, y: y))
    }
    
    override func constrainFrameRect(_ frameRect: NSRect, to screen: NSScreen?) -> NSRect {
        return frameRect
    }
}
