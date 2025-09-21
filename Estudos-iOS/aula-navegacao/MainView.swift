//
//  MainView.swift
//  Estudos-iOS
//
//  Created by nato on 14/09/25.
//
import SwiftUI

struct Playlist: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let isLikedSongs: Bool
}

struct HomeView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            Text("Home View")
                .foregroundColor(.white)
                .font(.largeTitle)
        }
    }
}

// MARK: - Library View

struct LibraryView: View {
    let playlists: [Playlist] = [
        Playlist(name: "Músicas Curtidas", imageName: "liked-songs", isLikedSongs: true),
        Playlist(name: "Rock Classics", imageName: "rock-classics", isLikedSongs: false),
        Playlist(name: "Indie Hits", imageName: "indie-hits", isLikedSongs: false),
        Playlist(name: "Hip Hop Essentials", imageName: "hip-hop-essentials", isLikedSongs: false),
        Playlist(name: "Eletronic Vibes", imageName: "electronic-vibes", isLikedSongs: false),
        Playlist(name: "Pop Up", imageName: "pop-up", isLikedSongs: false),
        Playlist(name: "Acoustic Chill", imageName: "acoustic-chill", isLikedSongs: false),
        Playlist(name: "Jazz Cafe", imageName: "jazz-cafe", isLikedSongs: false),
    ]

    @State private var contentOffset = CGSize.zero
    @State private var accumulatedOffset = CGSize.zero

    var body: some View {
        NavigationView {
   //         GeometryReader { geometry in
                ZStack {
                    Color.black.ignoresSafeArea()

                    VStack(alignment: .leading, spacing: 0) {
                        Text("Sua Biblioteca")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding()

                        let columns = [
                            GridItem(.flexible(), spacing: 16),
                            GridItem(.flexible(), spacing: 16)
                        ]

                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(playlists) { playlist in
                                if playlist.isLikedSongs {
                                    NavigationLink(destination: LikedSongsView()) {
                                        PlaylistCardView(playlist: playlist)
                                    }
                                } else {
                                    PlaylistCardView(playlist: playlist)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
//                    .offset(y: self.contentOffset.height)
//                    .gesture(
//                        DragGesture()
//                            .onChanged { gesture in
//                                self.contentOffset = CGSize(width: 0, height: gesture.translation.height + self.accumulatedOffset.height)
//                            }
//                            .onEnded { gesture in
//                                let scrollableHeight = (CGFloat(playlists.count) / 2 * 200) - geometry.size.height + 200 // Approximate content height
//                                let newHeight = self.contentOffset.height
//
//                                if newHeight > 0 {
//                                    withAnimation {
//                                        self.contentOffset.height = 0
//                                    }
//                                } else if -newHeight > scrollableHeight {
//                                    withAnimation {
//                                        self.contentOffset.height = -scrollableHeight
//                                    }
//                                }
//                                self.accumulatedOffset = self.contentOffset
//                            }
//                    )
               }
                .navigationBarHidden(true)
            //}
        }
    }
}

// MARK: - Playlist Card View

struct PlaylistCardView: View {
    let playlist: Playlist

    var body: some View {
        VStack(alignment: .leading) {
            Image(playlist.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: (UIScreen.main.bounds.width / 2) - 24, height: (UIScreen.main.bounds.width / 2) - 24)
                .clipped()

            Text(playlist.name)
                .foregroundColor(.white)
                .fontWeight(.semibold)
                .padding(.top, 4)
        }
    }
}

// MARK: - Liked Songs View

struct LikedSongsView: View {
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.purple, Color.black]), startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack {
                Text("Músicas Curtidas")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                Spacer()
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(false)
        .accentColor(.white)
    }
}


struct MainViewAula: View {
    var body: some View {
            TabView {
                HomeView()
                    .tabItem {
                        Image(systemName: "house.fill")
                        Text("Home")
                    }

                LibraryView()
                    .tabItem {
                        Image(systemName: "books.vertical.fill")
                        Text("Library")
                    }
            }
            .accentColor(.white)
        }

        
}


#Preview {
    MainViewAula()
}
