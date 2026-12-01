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
    var currentTrack: Track?
    var artwork: NSImage?

    private let nowPlayingService = NowPlayingService()
    
    func fetchTrack(){
        
        guard let service = nowPlayingService.fetchCurrentTrack() else{return }
        
        currentTrack = service
        
    }
    
    func fetchArtwork(imageURL: URL) async{
        let image = await nowPlayingService.fetchImage(imageURL: imageURL)
        artwork = image
    }
    
    func toggleExpanded() {
        isExpanded.toggle()

    }
    
    func togglePlaying(){
        isPlaying.toggle()
        
    }
    
    func nextTrack() async{
        nowPlayingService.nextTrack()
        
        await refreshTrack()
        
    }

    func previousTrack()async {
        nowPlayingService.previousTrack()
        await refreshTrack()
    }
    
    
    func refreshTrack()async{
        fetchTrack()
        guard let url = currentTrack?.artwork else{return}
        await fetchArtwork(imageURL: url)
    }
    
    
    
}
