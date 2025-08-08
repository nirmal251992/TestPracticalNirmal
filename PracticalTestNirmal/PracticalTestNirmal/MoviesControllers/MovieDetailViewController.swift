//
//  MovieDetailViewController.swift
//  PracticalTestNirmal
//
//  Created by NIRMAL on 08/08/25.
//

import UIKit
import RealmSwift
class MovieDetailViewController: UIViewController {

    @IBOutlet weak var posterImageVIew: UIImageView!
    
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var releaseDateLabel: UILabel!
    @IBOutlet weak var genresLabel: UILabel!
    @IBOutlet weak var overviewLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
 
    @IBOutlet weak var favouriteButton: UIButton!
   
    private let service = MovieService()
    private var currentMovie: MovieDetail?
    var movieId = Int()
    
   
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        loadMovieDetail()
    }
    
    
    private func setupUI() {
        favouriteButton.setTitle("Add to Favorites ❤️", for: .normal)
//        let realm = try? Realm()
//        let isFavorite = realm?.object(ofType: FavoriteMovie.self, forPrimaryKey: currentMovie?.id) != nil
//        if !isFavorite {
//            favouriteButton.setTitle("Add to Favorites ❤️", for: .normal)
//        } else {
//            favouriteButton.setTitle("Favorites ❤️", for: .normal)
//        }
       
    }
    //MARK: FAVOURITE BUTTN TAPPED
    @IBAction func btnTappedFavourite(_ sender: Any) {
        guard let movie = currentMovie else { return }

        let favorite = FavoriteMovie()
        favorite.id = movie.id
        favorite.title = movie.title
        favorite.posterPath = movie.poster_path
        favorite.releaseDate = movie.release_date
        favorite.rating = movie.vote_average

        do {
            let realm = try Realm()
            try realm.write {
                realm.add(favorite, update: .modified)
            }
            sendFavoriteNotification(for: movie.title)
        } catch {
            print("Failed to save favorite:", error)
        }
    }
    //MARK: LOAD PARTCULAR MOVIE DETAIL
    private func loadMovieDetail() {
          service.fetchMovieDetail(id: movieId) { [weak self] result in
              DispatchQueue.main.async {
                  switch result {
                  case .success(let detail):
                      self?.currentMovie = detail
                      self?.updateUI(with: detail)
                  case .failure(let error):
                      print("Failed to fetch movie detail:", error)
                  }
              }
          }
      }

      private func updateUI(with movie: MovieDetail) {
          titleLabel.text = "Title : \(movie.title)"
          releaseDateLabel.text = "Release Date: \(movie.release_date)"
          ratingLabel.text = "Rating: ⭐️ \(String(format: "%.1f", movie.vote_average))"
          genresLabel.text = "Genres: " + movie.genres.map { $0.name }.joined(separator: ", ")
          overviewLabel.text = "Overview: \(movie.overview)"

          if let url = movie.posterURL {
              loadImage(from: url, into: posterImageVIew)
          }
      }

      private func loadImage(from url: URL, into imageView: UIImageView) {
          URLSession.shared.dataTask(with: url) { data, _, error in
              guard let data = data, error == nil else { return }
              DispatchQueue.main.async {
                  imageView.image = UIImage(data: data)
              }
          }.resume()
      }
    
}
//MARK: SEND LOCAL NOTIFICATION WHEN MARKED AS FAVOURITE

extension MovieDetailViewController {

    private func sendFavoriteNotification(for movieTitle: String) {
        let content = UNMutableNotificationContent()
        content.title = "🎬 Favorite Movie"
        content.body = "You marked \"\(movieTitle)\" as favorite!"
        content.sound = .default

        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Notification error:", error)
            }
        }
    }

}
