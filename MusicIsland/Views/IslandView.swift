//
//  IslandView.swift
//  MusicIsland
//
//  Created by Петя on 30.11.2026.
//

import SwiftUI

struct IslandView: View{
    
    @Bindable var musicIslandViewModel: MusicIslandViewModel
    
    var body: some View{
        ZStack(alignment: .top){
            
            if musicIslandViewModel.isExpanded{
                MusicPlayerView(musicIslandViewModel: musicIslandViewModel)
                   
            }else{
                Image(systemName: "music.note")
                    .foregroundStyle(.pink)
                
                Text(musicIslandViewModel.currentTrack?.title ?? "")
                    .font(.caption)
                    .lineLimit(1)
                
                
                
            }
            
        }
        .frame(width: musicIslandViewModel.isExpanded ? 360 : 180,
               height: musicIslandViewModel.isExpanded ? 105 : 34)
        .background(Color.black)
        .clipShape(Capsule())
        .onTapGesture {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.78)){
                musicIslandViewModel.toggleExpanded()
            }
        }
        
    }
    
}

#Preview {
    ContentView()
}
