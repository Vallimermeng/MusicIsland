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
        
        IslandView(musicIslandViewModel: musicIslandViewModel)
            .frame(width: 380, height: 120, alignment: .top)
        
        
        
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
