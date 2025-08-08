//
//  ViewController.swift
//  PracticalTestNirmal
//
//  Created by NIRMAL on 08/08/25.
//

import UIKit
import Alamofire
import Combine

class ViewController: UIViewController {
    
    @IBOutlet weak var movieTableVIew: UITableView!
    private let searchController = UISearchController(searchResultsController: nil)
    private var viewModel: MovieListViewModel!
    private var cancellables = Set<AnyCancellable>()
    private let loadingIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .medium)
        indicator.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: 44)
        indicator.hidesWhenStopped = true
        return indicator
    }()
    
    init(endpoint: String = "popular") {
        super.init(nibName: nil, bundle: nil)
        viewModel = MovieListViewModel(endpoint: endpoint)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        self.viewModel = MovieListViewModel(endpoint: "popular") // or "now_playing"
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
    }
    
    //MARK: FAVOURITE BUTTON TAPPED
    @IBAction func btnTappedFavourite(_ sender: Any) {
        let main = UIStoryboard(name: "Main", bundle: nil)
        let favouriteMoviesVC = main.instantiateViewController(withIdentifier: "FavouriteMoviesListVC") as! FavouriteMoviesListVC
        self.navigationController?.pushViewController(favouriteMoviesVC, animated: true)
        
    }
    
    //MARK: SETUP INITIAL UI WHEN VIEW IS LOADED
    private func setupUI() {
        title = "Movies"
        view.backgroundColor = .systemBackground
        movieTableVIew.tableFooterView = loadingIndicator
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Search Movies"
        searchController.searchResultsUpdater = self
        definesPresentationContext = true
        navigationItem.searchController = searchController
        
    }
    //MARK: BIND VIEW MODEL TO FETCH DATA
    private func bindViewModel() {
        viewModel.$filteredMovies
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                self?.movieTableVIew.reloadData()
                self?.loadingIndicator.stopAnimating()
            }
            .store(in: &cancellables)
    }
}

//MARK: UITABLEVIEW METHODS
extension ViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.filteredMovies.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "MovieTableViewCell", for: indexPath) as? MovieTableViewCell else {
            return UITableViewCell()
        }
        
        let movie = viewModel.filteredMovies[indexPath.row]
        cell.configureMovieCell(with: movie)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let main = UIStoryboard(name: "Main", bundle: nil)
        let  movieDetailVC = main.instantiateViewController(withIdentifier: "MovieDetailViewController") as! MovieDetailViewController
        movieDetailVC.movieId = viewModel.filteredMovies[indexPath.row].id
        self.navigationController?.pushViewController(movieDetailVC, animated: true)
    }
    //MARK: LOAD MORE MOVIES USING PAGINATION
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let position = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let frameHeight = scrollView.frame.size.height
        
        if position > (contentHeight - frameHeight - 100),
           !viewModel.isLoading,
           viewModel.searchQuery.value.isEmpty {
            loadingIndicator.startAnimating()
            viewModel.fetchMovies()
        }
    }
}
//MARK: SEARCH MOVIE IN SEARCHCONTROLLER
extension ViewController: UISearchResultsUpdating, UISearchBarDelegate {
    func updateSearchResults(for searchController: UISearchController) {
        let query = searchController.searchBar.text ?? ""
        viewModel.searchQuery.send(query)
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        viewModel.searchQuery.send("")
    }
}
