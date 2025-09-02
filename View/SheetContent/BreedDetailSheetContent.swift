//
//  BreedDetailSheetContent.swift
//  Catograph
//
//  Created by Vira Fitriyani on 04/08/25.
//

import SwiftUI

struct BreedDetailSheetContent: View {
    let breed: CatBreed
    @ObservedObject var viewModel: CatographViewModel
    @State private var currentImageIndex = 0
    @State private var timer: Timer?
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Button(action: {
                    withAnimation(.snappy) {
                        viewModel.showBreedDetail = false
                        viewModel.selectedBreed = nil
                        viewModel.endSearch()
                    }
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: "chevron.left")
                            .font(.title3)
                            .foregroundColor(Color("#CEEDC0"))
                        
                        Text("Back")
                            .font(.headline)
                            .foregroundColor(Color("#CEEDC0"))
                    }
                }
                .buttonStyle(PlainButtonStyle())
                
                Spacer()
                
                Button("Close") {
                    withAnimation(.snappy) {
                        viewModel.showBreedDetail = false
                        viewModel.selectedBreed = nil
                        viewModel.endSearch()
                    }
                }
                .foregroundColor(Color("#CEEDC0"))
                .font(.headline)
            }
            .padding(.horizontal, 16)
            .padding(.top, 20)
            
            ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Image slideshow
                        TabView(selection: $currentImageIndex) {
                            ForEach(0..<breed.images.count, id: \.self) { index in
                                Image(breed.images[index])
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(height: 200)
                                    .clipped()
                                    .cornerRadius(12)
                                    .tag(index)
                            }
                        }
                        .frame(height: 200)
                        .tabViewStyle(PageTabViewStyle())
                        .onAppear {
                            startImageSlideshow()
                        }
                        .onDisappear {
                            stopImageSlideshow()
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(breed.name)
                                .font(.title2)
                                .foregroundColor(Color("#CEEDC0"))
                                .fontWeight(.bold)
                            
                            Text(breed.origin)
                                .font(.title3)
                                .foregroundColor(Color("#CEEDC0").opacity(0.8))
                        }
                        
                        Text(breed.description)
                            .font(.body)
                            .foregroundColor(Color("#CEEDC0"))
                       
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 12) {
                            SheetInfoCard(title: "Size", value: breed.size)
                            SheetInfoCard(title: "Coat", value: breed.coat)
                            SheetInfoCard(title: "Weight", value: breed.weight)
                            SheetInfoCard(title: "Lifespan", value: breed.lifespan)
                        }
                        
                        SheetDetailSection(title: "Temperament", content: breed.temperament)
                        
                        SheetDetailSection(title: "Characteristics", content: breed.characteristics)
                        
                        SheetDetailSection(title: "Colors", content: breed.colors)
                        
                        Spacer(minLength: 20)
                    }
                    .padding(.horizontal, 16)
                }
            
            Spacer()
        }
    }
    
    private func startImageSlideshow() {
        guard breed.images.count > 1 else { return }
        
        timer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { _ in
            Task { @MainActor in
                withAnimation(.easeInOut(duration: 0.5)) {
                    currentImageIndex = (currentImageIndex + 1) % breed.images.count
                }
            }
        }
    }
    
    private func stopImageSlideshow() {
        timer?.invalidate()
        timer = nil
    }
}

struct SheetInfoCard: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundColor(Color("#CEEDC0").opacity(0.8))
                .fontWeight(.medium)
            
            Text(value)
                .font(.subheadline)
                .foregroundColor(Color("#CEEDC0"))
                .fontWeight(.semibold)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(10)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color("#CEEDC0").opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color("#CEEDC0").opacity(0.2), lineWidth: 1)
                )
        )
    }
}

struct SheetDetailSection: View {
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(Color("#CEEDC0"))
                .fontWeight(.semibold)
            
            Text(content)
                .font(.body)
                .foregroundColor(Color("#CEEDC0").opacity(0.9))
        }
    }
}
