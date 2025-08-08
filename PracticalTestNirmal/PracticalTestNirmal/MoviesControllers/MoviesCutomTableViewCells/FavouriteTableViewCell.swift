//
//  FavouriteTableViewCell.swift
//  PracticalTestNirmal
//
//  Created by NIRMAL on 08/08/25.
//

import UIKit

class FavouriteTableViewCell: UITableViewCell {
    
    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var movieTitleLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var releaseDateLabel: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    func configureFavouriteMoviewCell(with movie: FavoriteMovie) {
        movieTitleLabel.text = movie.title
        releaseDateLabel.text = "Release: \(movie.releaseDate)"
        let formattedRating = String(format: "%.1f", movie.rating)
        ratingLabel.text = " ⭐️ \(formattedRating)/10"
        
        if let urlString = movie.posterPath {
            let imageUrl =  URL(string: "https://image.tmdb.org/t/p/w500\(urlString)") ?? URL(string: "")
            URLSession.shared.dataTask(with: imageUrl!) { data, _, _ in
                if let data = data {
                    DispatchQueue.main.async {
                        self.posterImageView.image = UIImage(data: data)
                    }
                }
            }.resume()
        } else {
            posterImageView.image = nil
        }
    }
    
}
