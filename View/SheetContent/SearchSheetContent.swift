import SwiftUI

struct SearchSheetContent: View {
    @ObservedObject var viewModel: CatographViewModel
    @FocusState private var isSearchFieldFocused: Bool
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(Color("#6B865F"))
                    .padding(.leading, 12)
                
                TextField("Search Cat Breed", text: $viewModel.searchText)
                    .focused($isSearchFieldFocused)
                    .textFieldStyle(PlainTextFieldStyle())
                    .padding(.vertical, 12)
                    .onChange(of: viewModel.searchText) { _ in
                        viewModel.searchBreeds()
                    }
                    .onTapGesture {
                        if !isSearchFieldFocused {
                            viewModel.startSearch()
                        }
                        isSearchFieldFocused = true
                    }
                
                if !viewModel.searchText.isEmpty {
                    Button(action: {
                        viewModel.searchText = ""
                        viewModel.searchBreeds()
                        isSearchFieldFocused = false
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(Color("#6B865F"))
                            .padding(.trailing, 12)
                    }
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color("#CEEDC0"))
            )
            .padding(.horizontal, 16)
            .padding(.top, 20)
            
            if viewModel.searchResults.isEmpty && !viewModel.searchText.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "pawprint")
                            .font(.system(size: 48))
                            .foregroundColor(Color("#CEEDC0"))
                        
                        Text("No breeds found")
                            .font(.title3)
                            .fontWeight(.medium)
                            .foregroundColor(Color("#CEEDC0"))
                        
                        Text("Try searching for a different breed name")
                            .font(.body)
                            .foregroundColor(Color("#CEEDC0"))
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 20)
                } else if !viewModel.searchText.isEmpty {
                    ScrollView {
                        LazyVStack(spacing: 0) {
                            ForEach(viewModel.searchResults) { breed in
                                SearchResultRow(breed: breed) {
                                    viewModel.selectBreed(breed)
                                }
                                .padding(.horizontal, 16)
                            }
                        }
                    }
                } else {
                    VStack(spacing: 16) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 48))
                            .foregroundColor(Color("#CEEDC0"))
                        
                        Text("Search for cat breeds")
                            .font(.title3)
                            .fontWeight(.medium)
                            .foregroundColor(Color("#CEEDC0"))
                        
                        Text("Start typing to find cat breeds from around the world")
                            .font(.body)
                            .foregroundColor(Color("#CEEDC0"))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .padding(.top, 20)
                }
                
                Spacer()
        }
    }
}

struct SearchResultRow: View {
    let breed: CatBreed
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                Button(action: onTap) {
                    Image(systemName: "pawprint.fill")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 25, height: 25)
                        .background(
                            Circle()
                                .fill(Color.orange)
                                .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 2)
                        )
                }
                .buttonStyle(PlainButtonStyle())
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(breed.name)
                        .font(.headline)
                        .foregroundColor(Color("#CEEDC0"))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text(breed.origin)
                        .font(.caption)
                        .foregroundColor(Color("#CEEDC0").opacity(0.8))
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                Spacer()
            }
            .padding(.vertical, 12)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
