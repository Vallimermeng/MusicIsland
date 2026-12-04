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
    
    func fetchCurrentTrack() -> Track? {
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
    
    func nextTrack(){
        let script = #"""
            tell application "Safari"
                repeat with w in windows
                    repeat with t in tabs of w
                        if (URL of t) contains "music.yandex.ru" then
                            do JavaScript "
                                document.querySelector('[aria-label=\"Следующая песня\"]')?.click();
                            " in t
                            return
                        end if
                    end repeat
                end repeat
            end tell
            """#
        
        executeString(script: script)
    }
    
    func previousTrack(){
        let script = #"""
            tell application "Safari"
                repeat with w in windows
                    repeat with t in tabs of w
                        if (URL of t) contains "music.yandex.ru" then
                            do JavaScript "
                                document.querySelector('[aria-label=\"Предыдущая песня\"]')?.click();
                            " in t
                            return
                        end if
                    end repeat
                end repeat
            end tell
            """#
        
        executeString(script: script)
    }
    
    func stopTrack(){
        let script = #"""
            tell application "Safari"
                repeat with w in windows
                    repeat with t in tabs of w
                        if (URL of t) contains "music.yandex.ru" then
                            do JavaScript "
                                document.querySelector('[aria-label=\"Пауза\"]')?.click();
                            " in t
                            return
                        end if
                    end repeat
                end repeat
            end tell
            """#
        
        executeString(script: script)
    }
    
    func resumeTrack(){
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
        
        executeString(script: script)
    }
    
    func addToFavorites() {
        let script = #"""
            tell application "Safari"
                repeat with w in windows
                    repeat with t in tabs of w
                        if (URL of t) contains "music.yandex.ru" then
                            do JavaScript "
                                document.querySelector('button[aria-label=\"Нравится\"]')?.click();
                            " in t
                            return
                        end if
                    end repeat
                end repeat
            end tell
            """#

        executeString(script: script)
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
    
    
    
    
    
   
}


