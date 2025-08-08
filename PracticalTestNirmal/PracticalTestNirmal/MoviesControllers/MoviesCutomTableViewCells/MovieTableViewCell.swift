//
//  MovieTableViewCell.swift
//  PracticalTestNirmal
//
//  Created by NIRMAL on 08/08/25.
//

import UIKit

class MovieTableViewCell: UITableViewCell {
    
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
    
    func configureMovieCell(with movie: Movie) {
        movieTitleLabel.text = movie.title
        releaseDateLabel.text = "Release: \(movie.release_date)"
        let formattedRating = String(format: "%.1f", movie.vote_average)
        ratingLabel.text = " ⭐️ \(formattedRating)/10"
        if let url = movie.posterURL {
            URLSession.shared.dataTask(with: url) { data, _, _ in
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
