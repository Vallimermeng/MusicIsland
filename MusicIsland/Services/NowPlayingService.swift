//
//  NowPlayingService.swift
//  MusicIsland
//
//  Created by Петя on 30.11.2026.
//

import Observation
import Foundation
import AppKit

@Observable
class NowPlayingService{
    var artwork: NSImage?
    
    func fetchCurrentTrack() -> Track? {
        let script = #"""
            tell application "Safari"
                set trackInfo to do JavaScript "JSON.stringify((()=>{const m=navigator.mediaSession.metadata; return m ? {title:m.title, artist:m.artist, artwork:m.artwork.length ? m.artwork[m.artwork.length-1].src : null} : null})())" in current tab of front window
                return trackInfo
            end tell
            """#

        var error: NSDictionary?

        guard let appleScript = NSAppleScript(source: script) else {
            print("Не удалось создать AppleScript")
            return nil
        }

        let output = appleScript.executeAndReturnError(&error)

        if let error = error {
            print("Ошибка AppleScript: \(error)")
            return nil
        }

        guard let jsonString = output.stringValue else {
            return nil
        }
        
        guard let jsonData = jsonString.data(using: .utf8) else {
            return nil
        }

        do {
            let track = try JSONDecoder().decode(Track.self, from: jsonData)


            return track
        } catch {
            print("error")
            return nil
        }
    }
    
    
    func fetchImage(imageURL: URL)async -> NSImage?{
        do{
            let (data, _) = try await URLSession.shared.data(from: imageURL)
            
            artwork = NSImage(data: data)
            return artwork
        }
        catch{
            print(error)
            return nil
        }
        
    }
    
    
    
    
   
}


