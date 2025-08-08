//
//  FavouriteMoviesListVC.swift
//  PracticalTestNirmal
//
//  Created by NIRMAL on 08/08/25.
//

import UIKit
import RealmSwift

class FavouriteMoviesListVC: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var favouriteMoviesTableView: UITableView!
    
    private var favorites: [FavoriteMovie] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Favorites"
        fetchFavorites()
    }
    
    private func fetchFavorites() {
        do {
            let realm = try Realm()
            favorites = Array(realm.objects(FavoriteMovie.self)).reversed()
            favouriteMoviesTableView.reloadData()
        } catch {
            print("Error fetching favorites:", error)
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        favorites.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let favouriteMovie = favorites[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "FavouriteTableViewCell", for: indexPath) as! FavouriteTableViewCell
        cell.configureFavouriteMoviewCell(with: favouriteMovie)
        return cell
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
