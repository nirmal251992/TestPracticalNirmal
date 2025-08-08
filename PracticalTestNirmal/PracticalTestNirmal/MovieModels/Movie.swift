//
//  Moview.swift
//  PracticalTestNirmal
//
//  Created by NIRMAL on 08/08/25.
//

import Foundation

struct Movie: Decodable, Identifiable {
    let id: Int
    let title: String
    let release_date: String
    let vote_average: Double
    let poster_path: String?
    let overview: String?

    var posterURL: URL? {
        guard let path = poster_path else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(path)")
    }
}

struct MovieResponse: Decodable {

    let results: [Movie]
    let page: Int
    let total_pages: Int
}

struct MovieDetail: Decodable,Identifiable {
    let id: Int
    let title: String
    let overview: String
    let genres: [Genre]
    let release_date: String
    let vote_average: Double
    let poster_path: String?

    var posterURL: URL? {
        guard let path = poster_path else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(path)")
    }
}

struct Genre: Decodable {
    let id: Int
    let name: String
}
