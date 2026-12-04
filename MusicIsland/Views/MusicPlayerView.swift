//
//  MusicPlayerView.swift
//  MusicIsland
//
//  Created by Петя on 30.11.2026.
//

import SwiftUI

struct MusicPlayerView: View{
    @Bindable var musicIslandViewModel: MusicIslandViewModel
    
    var body: some View{
        HStack(spacing: 15){
            
            if let artwork = musicIslandViewModel.artwork{
                Image(nsImage: artwork)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 55, height: 55)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }else{
                Image(systemName: "music.note")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 55, height: 55)
            }
            

            VStack(alignment: .leading, spacing: 8){
                Text(musicIslandViewModel.currentTrack?.title ?? "Не обнаружен трек")
                Text(musicIslandViewModel.currentTrack?.artist ?? "Не обнаружен исполнитель")
                    
                    
                HStack(alignment: .center, spacing: 15){
                    Button {
                        Task{
                            await musicIslandViewModel.previousTrack()
                        }
                    } label: {
                        Image(systemName: "backward.end.fill")
                    }
                    
                    Button{
                        Task{
                            await musicIslandViewModel.togglePlaying()
                        }
                    }label:{
                        Image(systemName: musicIslandViewModel.isPlaying ? "pause.fill" : "play.fill")
                    }
                    
                    Button {
                        Task{
                            
                            await musicIslandViewModel.nextTrack()
                        }
                        
                    } label: {
                        Image(systemName: "forward.end.fill")
                    }
                    
                    
                    Button{
                        Task{
                            await musicIslandViewModel.addToFavorites()
                        }
                    }label:{
                        Image(systemName: "star")
                    }
                    
                }
                
            }
            
            
            
                
            
            
        }
        .padding()
        .foregroundStyle(.white)
        
        
        .onAppear {
//            Task{
//                await musicIslandViewModel.fetchTrack()
//            }
//            guard let url = musicIslandViewModel.currentTrack?.artwork else{return}
//            Task{
//                await musicIslandViewModel.fetchArtwork(imageURL: url)
//            }
            Task{
                while !Task.isCancelled{
                    await musicIslandViewModel.refreshTrack()
                    
                    try? await Task.sleep(for: .seconds(2))
                }
            }
            
        }
//        .onDisappear {
//            
//        }
    }
}

#Preview {
    MusicPlayerView(musicIslandViewModel: MusicIslandViewModel())
}
