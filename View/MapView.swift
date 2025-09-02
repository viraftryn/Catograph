//
//  MapView.swift
//  Catograph
//
//  Created by Vira Fitriyani on 03/08/25.
//

import SwiftUI
import MapKit

struct MapView: View {
    @ObservedObject var viewModel: CatographViewModel
    
    var body: some View {
        Map(coordinateRegion: $viewModel.region, annotationItems: viewModel.searchResults) { breed in
            MapAnnotation(coordinate: breed.coordinate) {
                PawAnnotationView(breed: breed, isSearching: viewModel.isSearching) {
                    viewModel.selectBreed(breed)
                }
            }
        }
        .ignoresSafeArea()
    }
}

struct PawAnnotationView: View {
    let breed: CatBreed
    let isSearching: Bool
    let onTap: () -> Void
    
    var body: some View {
        VStack(spacing: 6) {
            if isSearching {
                Text(breed.name)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemBackground))
                            .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
                    )
                    .animation(.easeInOut(duration: 0.3), value: isSearching)
            }
            
            Button(action: onTap) {
                Image(systemName: "pawprint.fill")
                    .font(.title2)
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        Circle()
                            .fill(Color.orange)
                            .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 2)
                    )
            }
            .scaleEffect(isSearching ? 1.2 : 1.0)
            .animation(.easeInOut(duration: 0.3), value: isSearching)
        }
    }
}


#Preview {
    MapView(viewModel: CatographViewModel())
}
