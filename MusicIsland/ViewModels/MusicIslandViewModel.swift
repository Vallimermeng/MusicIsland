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

    private let nowPlayingService = NowPlayingService()
    
    func fetchTrack()async{
        let service = nowPlayingService
        let track = await withCheckedContinuation{ (continuation: CheckedContinuation<Track?, Never>) in
            DispatchQueue.global().async{
                let result = service.fetchCurrentTrack()
                continuation.resume(returning: result)
            }
        }
        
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
        let service = nowPlayingService
        await withCheckedContinuation {(continuation: CheckedContinuation<Void, Never>) in

            DispatchQueue.global().async {
                service.nextTrack()
                continuation.resume()
            }
        }
        
        await refreshTrack()
        
    }

    func previousTrack()async {
        let service = nowPlayingService
        await withCheckedContinuation{(continuation: CheckedContinuation<Void, Never>) in
            DispatchQueue.global().async{
                service.previousTrack()
                continuation.resume()
            }
            
        }
        await refreshTrack()
    }
    
    func stopTrack() async{
        nowPlayingService.stopTrack()
        
    }
    
    func resumeTrack() async{
        nowPlayingService.resumeTrack()
        
    }
    
    func addToFavorites() async {
        let service = nowPlayingService

        await withCheckedContinuation { (continuation: CheckedContinuation<Void, Never>) in
            DispatchQueue.global().async {
                service.addToFavorites()
                continuation.resume()
            }
        }
    }
    
    func refreshTrack()async{
        if isExpanded{
            try? await Task.sleep(for: .milliseconds(500))
            await fetchTrack()
            guard let url = currentTrack?.artwork else{return}
            
            await fetchArtwork(imageURL: url)
        }else{
            await fetchTrack()
        }
    }
    
    
    
    
    
    
    
    
}
