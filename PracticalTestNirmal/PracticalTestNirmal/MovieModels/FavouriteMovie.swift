//
//  FavouriteMovie.swift
//  PracticalTestNirmal
//
//  Created by NIRMAL on 08/08/25.
//

import Foundation
import RealmSwift

class FavoriteMovie: Object {
    @Persisted(primaryKey: true) var id: Int
    @Persisted var title: String
    @Persisted var posterPath: String?
    @Persisted var releaseDate: String
    @Persisted var rating: Double
}
