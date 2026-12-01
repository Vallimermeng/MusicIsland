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
            
            
            Capsule()
                .fill(.black)
                .frame(width: musicIslandViewModel.isExpanded ? 350 : 180, height: musicIslandViewModel.isExpanded ? 100 : 30)
                .animation(.easeInOut(duration: 0.45), value: musicIslandViewModel.isExpanded)
                .onTapGesture {
                    musicIslandViewModel.toggleExpanded()
                }
                
            
            if musicIslandViewModel.isExpanded{
                MusicPlayerView(musicIslandViewModel: musicIslandViewModel)
                   
            }else{
                Image(systemName: "music.note")
                    
                    
            }
            
            
            
            
        }
        
        
    }
    
}

#Preview {
    ContentView()
}
