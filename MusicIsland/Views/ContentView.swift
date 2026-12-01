//
//  ContentView.swift
//  MusicIsland
//
//  Created by Петя on 30.11.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var musicIslandViewModel = MusicIslandViewModel()
    
    var body: some View {
        ZStack{
            IslandView(musicIslandViewModel: musicIslandViewModel)
            
            MusicPlayerView(musicIslandViewModel: musicIslandViewModel)
            
            
        }
        .onAppear(){
            let service = NowPlayingService()

            if let track = service.fetchCurrentTrack() {
                print("Название: \(track.title)")
                print("Исполнитель: \(track.artist)")
                print("Обложка: \(String(describing: track.artwork))")
            } else {
                print("Не удалось получить трек")
            }
            
            
        }
        
    }


}

#Preview {
    ContentView()
}
