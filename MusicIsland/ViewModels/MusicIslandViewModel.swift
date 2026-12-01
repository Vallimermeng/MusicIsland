//
//  MusicIslandViewModel.swift
//  MusicIsland
//
//  Created by Петя on 30.11.2026.
//

import SwiftUI
import Observation

@Observable
class MusicIslandViewModel{
    var isExpanded: Bool = false
    var isPlaying: Bool = false
    var currentTrack = ""
        var currentArtist = ""
        var artwork: NSImage?

        private let nowPlayingService = NowPlayingService()
    
    func toggleExpanded() {
        isExpanded.toggle()

    }
    
    func togglePlaying(){
        isPlaying.toggle()
        
    }
    
    func nextTrack() {
        
    }

    func previousTrack() {
        
    }
    
    
    
}
