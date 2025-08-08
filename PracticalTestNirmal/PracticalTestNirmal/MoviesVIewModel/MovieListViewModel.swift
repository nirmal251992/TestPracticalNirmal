//
//  MovieListViewModel.swift
//  PracticalTestNirmal
//
//  Created by NIRMAL on 08/08/25.
//
import UIKit
import Combine


class MovieListViewModel {
    @Published var allMovies: [Movie] = []
    @Published var filteredMovies: [Movie] = []
    
    let searchQuery = CurrentValueSubject<String, Never>("")
    
    var currentPage = 1
    var isLoading = false
    var canLoadMore = true
    
    private let service: MovieService
    private var cancellables = Set<AnyCancellable>()
    
    init(endpoint: String) {
        self.service = MovieService(endpoint: endpoint)
        bindSearch()
        fetchMovies()
    }
    
    //MARK: FETCH MOVIES
    func fetchMovies() {
        guard !isLoading, canLoadMore else { return }
        
        isLoading = true
        
        service.fetchMovies(page: currentPage)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
            } receiveValue: { [weak self] response in
                guard let self = self else { return }
                self.allMovies += response.results
                self.currentPage += 1
                self.canLoadMore = response.page < response.total_pages
                self.filterMovies()
            }
            .store(in: &cancellables)
    }
    
    private func bindSearch() {
        searchQuery
            .debounce(for: .milliseconds(500), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] _ in
                self?.filterMovies()
            }
            .store(in: &cancellables)
    }
    //MARK: SET ALL MOVIES OR WHEN SEARCH MOVIE FILTER MOVIE
    private func filterMovies() {
        let query = searchQuery.value.lowercased()
        if query.isEmpty {
            filteredMovies = allMovies
        } else {
            filteredMovies = allMovies.filter {
                $0.title.lowercased().contains(query)
            }
        }
    }
}

