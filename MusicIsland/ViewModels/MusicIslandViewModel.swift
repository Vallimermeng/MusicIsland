//
//  MusicIslandViewModel.swift
//  MusicIsland
//
//  Created by Петя on 30.11.2026.
//

import SwiftUI
import Observation

@MainActor
@Observable
class MusicIslandViewModel{
    var isExpanded: Bool = false
    var isPlaying: Bool = true
    
    var currentTrack: Track?
    var artwork: NSImage?
    var loadedArtworkURL: URL?

    private let nowPlayingService: NowPlayingService
    
    init(service: NowPlayingService){
        nowPlayingService = service
    }
    
    func fetchTrack()async{

        let track = await nowPlayingService.fetchCurrentTrack()
        currentTrack = track
    }
    
    func fetchArtwork(imageURL: URL) async{
        let image = await nowPlayingService.fetchImage(imageURL: imageURL)
        artwork = image
    }
    
    func toggleExpanded() {
        isExpanded.toggle()
    }
    
    func togglePlaying() async {
        if isPlaying {
            await stopTrack()
            isPlaying = false
        } else {
            await resumeTrack()
            isPlaying = true
        }
    }
    
    func nextTrack() async{
        await nowPlayingService.nextTrack()
        await refreshTrack()
        
    }

    func previousTrack()async {
        await nowPlayingService.previousTrack()
        await refreshTrack()
    }
    
    func stopTrack() async{
        await nowPlayingService.stopTrack()
    }
    
    func resumeTrack() async{
        await nowPlayingService.resumeTrack()
    }
    
    func addToFavorites() async {
        await nowPlayingService.addToFavorites()
    }
    
    func refreshTrack()async{
        if isExpanded{
            try? await Task.sleep(for: .milliseconds(500))
            
            await fetchTrack()
            guard let url = currentTrack?.artwork else{return}
            
            if url == loadedArtworkURL{
                return
            }
            
            await fetchArtwork(imageURL: url)
            loadedArtworkURL = url
        }else{
            await fetchTrack()
        }
    }
    
    
    
    
}
