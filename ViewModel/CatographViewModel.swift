//
//  CatographViewModel.swift
//  Catograph
//
//  Created by Vira Fitriyani on 03/08/25.
//

import Foundation
import SwiftUI
import MapKit

class CatographViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var isSearching = false
    @Published var selectedBreed: CatBreed?
    @Published var showBreedDetail = false
    @Published var showOnboarding = true
    @Published var currentOnboardingPage = 0
    @Published var isSheetOpen = false
    @Published var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 20, longitude: 0),
        span: MKCoordinateSpan(latitudeDelta: 80, longitudeDelta: 80)
    )
    @Published var searchResults: [CatBreed] = []
    
    let catData = CatData()
    
    init() {
        searchResults = catData.catBreeds
    }
    
    func searchBreeds() {
        searchResults = catData.searchBreeds(with: searchText)
        
        if !searchResults.isEmpty && !searchText.isEmpty {
            let firstResult = searchResults[0]
            withAnimation(.easeInOut(duration: 1.0)) {
                region = MKCoordinateRegion(
                    center: firstResult.coordinate,
                    span: MKCoordinateSpan(latitudeDelta: 20, longitudeDelta: 20)
                )
            }
        }
    }
    
    func selectBreed(_ breed: CatBreed) {
        selectedBreed = breed
        showBreedDetail = true
    }
    
    func nextOnboarding() {
        if currentOnboardingPage < 3 {
            withAnimation(.easeInOut(duration: 0.5)) {
                currentOnboardingPage += 1
            }
        } else {
            completeOnboarding()
        }
    }
    
    func completeOnboarding() {
        withAnimation(.easeInOut(duration: 0.8)) {
            showOnboarding = false
        }
    }
    
    func startSearch() {
        isSearching = true
        if !isSheetOpen {
            withAnimation(.snappy) {
                isSheetOpen = true
            }
        }
    }
    
    func endSearch() {
        isSearching = false
        searchText = ""
        searchResults = catData.catBreeds
        
        withAnimation(.easeInOut(duration: 1.0)) {
            region = MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 20, longitude: 0),
                span: MKCoordinateSpan(latitudeDelta: 80, longitudeDelta: 80)
            )
        }
    }
    
    func toggleSheet() {
        withAnimation(.snappy) {
            isSheetOpen.toggle()
        }
    }
}
