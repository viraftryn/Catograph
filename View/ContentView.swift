//
//  ContentView.swift
//  Catograph
//
//  Created by Vira Fitriyani on 03/08/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CatographViewModel()
    
    var body: some View {
        NavigationStack {
            GeometryReader { proxy in
                let size = proxy.size
                ZStack {
                    MapView(viewModel: viewModel)
                        .opacity(viewModel.showOnboarding ? 0.3 : 1.0)
                    
                    VStack {
                        Text("Catograph")
                            .font(.system(size: 32, weight: .bold, design: .default))
                            .foregroundColor(Color("#6B865F"))
                            .padding(.top, 20)
                        
                        Spacer()
                    }
                    
                    if !viewModel.showOnboarding {
                        CustomMapSheet(size: size, viewModel: viewModel)
                    }
                    
                    if viewModel.showOnboarding {
                        OnboardingView(viewModel: viewModel)
                            .transition(.opacity)
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .animation(.easeInOut(duration: 0.5), value: viewModel.showOnboarding)
    }
    
    @ViewBuilder
    func CustomMapSheet(size: CGSize, viewModel: CatographViewModel) -> some View {
        ZStack(alignment: .leading) {
            VStack(spacing: 0) {
                SheetContentView(viewModel: viewModel)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .overlay(alignment: .top) {
                Capsule()
                    .fill(Color("#B4E29F"))
                    .frame(width: 50, height: 4)
                    .padding(.top, 8)
                    .clipShape(.rect)
            }
        }
        .background(Color("#74A65D"), in: .rect(cornerRadius: 15, style: .continuous))
        .padding(.leading, 8)
        .frame(
            width: size.width / 2.8,
            height: size.height * 0.8
        )
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .offset(y: 0)
        .onAppear {
            viewModel.isSheetOpen = true
        }
    }
}

struct SheetContentView: View {
    @ObservedObject var viewModel: CatographViewModel
    
    var body: some View {
        if let selectedBreed = viewModel.selectedBreed, viewModel.showBreedDetail {
            BreedDetailSheetContent(breed: selectedBreed, viewModel: viewModel)
        } else {
            SearchSheetContent(viewModel: viewModel)
        }
    }
}

#Preview {
    ContentView()
}
