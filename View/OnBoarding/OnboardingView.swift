//
//  OnboardingView.swift
//  Catograph
//
//  Created by Vira Fitriyani on 03/08/25.
//

import SwiftUI

struct OnboardingPage {
    let title: String
    let buttonText: String
}

struct OnboardingView: View {
    @ObservedObject var viewModel: CatographViewModel
    
    private let onboardingData = [
        OnboardingPage(
            title: "Hello Cat Explorer! Welcome to the Catograph, and let's learn together about cats in the world! 🌍",
            buttonText: "NEXT"
        ),
        OnboardingPage(
            title: "You can pinch the world map for zoom in and out! 🗺️",
            buttonText: "NEXT"
        ),
        OnboardingPage(
            title: "And you can search a breed by the name 🔍",
            buttonText: "NEXT"
        ),
        OnboardingPage(
            title: "Tap the paw point 🐾 to learn about the cat breed! 🐱",
            buttonText: "OK"
        )
    ]
    
    var body: some View {
        VStack {
            Spacer()
            
            VStack(spacing: 20) {
                Text(onboardingData[viewModel.currentOnboardingPage].title)
                    .font(.title2)
                    .fontWeight(.medium)
                    .multilineTextAlignment(.center)
                    .foregroundColor(Color("#6B865F"))
                    .padding(.horizontal, 20)
                    .frame(minHeight: 60)
                
                HStack(spacing: 8) {
                    ForEach(0..<4, id: \.self) { index in
                        Capsule()
                            .fill(index == viewModel.currentOnboardingPage ? Color("#6B865F") : Color("#B4E29F"))
                            .frame(width: index == viewModel.currentOnboardingPage ? 24 : 8, height: 8)
                    }
                }
                .frame(height: 8)
                .padding(.vertical, 10)
                
                Button(action: {
                    viewModel.nextOnboarding()
                }) {
                    Text(onboardingData[viewModel.currentOnboardingPage].buttonText)
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 100, height: 44)
                        .background(Color("#6B865F"))
                        .cornerRadius(10)
                }
                .padding(.horizontal, 24)
            }
            .frame(width: 550, height: 220)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color("#CEEDC0"))
                    .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
            )
            .padding(.horizontal, 150)
            
            Spacer()
        }
        .background(Color.black.opacity(0.3))
    }
}

#Preview {
    OnboardingView(viewModel: CatographViewModel())
}
