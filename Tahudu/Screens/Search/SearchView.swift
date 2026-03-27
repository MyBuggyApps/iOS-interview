//
//  SearchView.swift
//  Tahudu
//

import SwiftUI

// MARK: - Screen

struct SearchView: View {

    // MARK: Private variables
    @StateObject private var viewModel = SearchViewModel()

    // MARK: Body
    var body: some View {
        VStack(spacing: 0) {
            headerView
            propertyListing
            if viewModel.isLoading {
                ProgressView()
                    .padding()
            }
        }
    }
    
    // MARK: HeaderView
    private var headerView: some View {
        SearchHeaderView(leftButtons: [
            TahuduIconButton(type: .filter, action: viewModel.filterButtonTapped),
            TahuduIconButton(type: .sort, action: viewModel.sortButtonTapped)
        ], rightButtons: [
            TahuduIconButton(type: .favourite(viewModel.showOnlyFavorites), action: viewModel.favouriteButtonTapped)
        ])
        .background(Color.white)
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
    }
    
    // MARK: PropertyListing
    private var propertyListing: some View {
        ScrollView {
            LazyVStack(spacing: 20) {
                ForEach(viewModel.filteredProperties) { property in
                    PropertyCardView(
                        property: property,
                        isFavorite: viewModel.isFavorite(property.id),
                        onFavoriteTap: {
                            viewModel.toggleFavorite(id: property.id)
                        }
                    )
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
            .padding(.bottom, 30)
        }
        .background(Color(.systemGroupedBackground))
        .task {
            await viewModel.fetchProperties()
        }
    }
}

// MARK: - Preview

struct SearchView_Previews: PreviewProvider {
    static var previews: some View {
        SearchView()
    }
}
