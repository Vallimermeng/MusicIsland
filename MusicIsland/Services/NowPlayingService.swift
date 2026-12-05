//
//  NowPlayingService.swift
//  MusicIsland
//
//  Created by Петя on 30.11.2026.
//

import Observation
import Foundation
import AppKit


nonisolated class NowPlayingService{
    
    func fetchCurrentTrack() async -> Track?{
        await runOffMain{
            self.fetchCurrentTrackSync()
        }
    }
    
    private func fetchCurrentTrackSync() -> Track? {
        let script = #"""
            tell application "Safari"
                repeat with w in windows
                    repeat with t in tabs of w
                        if (URL of t) contains "music.yandex.ru" then
                            set trackInfo to do JavaScript "JSON.stringify((()=>{const m=navigator.mediaSession.metadata; return m ? {title:m.title, artist:m.artist, artwork:m.artwork && m.artwork.length ? m.artwork[m.artwork.length-1].src : null} : null})())" in t
                            return trackInfo
                        end if
                    end repeat
                end repeat
                return "null"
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
            
            return NSImage(data: data)
        }
        catch{
            print(error)
            return nil
        }
        
    }
    
    func nextTrack()async{
        await performAction(element: "Следующая песня")
    }
    
    func previousTrack()async{
        await performAction(element: "Предыдущая песня")
    }
    
    func stopTrack()async {
        await performAction(element: "Пауза")
    }
    
    func resumeTrack()async {
        let script = #"""
            tell application "Safari"
                repeat with w in windows
                    repeat with t in tabs of w
                        if (URL of t) contains "music.yandex.ru" then
                            do JavaScript "document.querySelector('button.VibePlayerControls_playButton__vnoer')?.click();" in t
                            return
                        end if
                    end repeat
                end repeat
            end tell
            """#
        
        await runOffMain{
            self.executeString(script: script)
        }
    }
    
    func addToFavorites()async {
        await performAction(element: "Нравится")
    }
    
    
    private func executeString(script: String){
        var error: NSDictionary?
        
        guard let appleScript = NSAppleScript(source: script) else{
            return
        }
        
        appleScript.executeAndReturnError(&error)
        if let error = error{
            print("Ошибка AppleScript: \(error)")
            return
        }
        
    }
    
    private func performAction(element: String) async{
        let script = scriptBuilder(element: element)
        await runOffMain{
            self.executeString(script: script)
        }
        
    }
    
    private func scriptBuilder(element: String) -> String{
        let script = #"""
                tell application "Safari"
                    repeat with w in windows
                        repeat with t in tabs of w
                            if (URL of t) contains "music.yandex.ru" then
                                do JavaScript "document.querySelector('button[aria-label=\"\#(element)\"]')?.click();" in t
                                return
                            end if
                        end repeat
                    end repeat
                end tell
                """#
        return script
    }
    
    private func runOffMain<T>(_ work: @escaping () -> T) async -> T{
        await withCheckedContinuation { continuation in
            DispatchQueue.global().async {
                continuation.resume(returning: work())
            }
        }
    }
    
    
    
    
    
   
}


