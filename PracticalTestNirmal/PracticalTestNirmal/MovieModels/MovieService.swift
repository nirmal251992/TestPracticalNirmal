//
//  MovieService.swift
//  PracticalTestNirmal
//
//  Created by NIRMAL on 08/08/25.
//

import Foundation
import Alamofire
import Combine

class MovieService {
    private let baseURL = "https://api.themoviedb.org/3/movie/"
    private let endpoint: String
    private let bearerToken = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI4YzY1NTUyMzlkYjc4NThlZTEwZTRhNmFmNzk0OGYxYiIsIm5iZiI6MTc1NDYzODc2OS45NzgsInN1YiI6IjY4OTVhOWIxMzQ4MDE5NWFhNDY2ZWM4NiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.Tm7cIBNRw_cStxpFPRCWuNPTgWDXFdt-El60xZAWaIs"
    
    init(endpoint: String = "popular") {
        self.endpoint = endpoint
    }
    
    //MARK: FETCH POPULAR MOVIES LIST
    func fetchMovies(page: Int) -> AnyPublisher<MovieResponse, Error> {
        let url = "\(baseURL)\(endpoint)?page=\(page)"
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(bearerToken)"
        ]
        
        return AF.request(url, headers: headers)
            .validate()
            .publishDecodable(type: MovieResponse.self)
            .value()
            .mapError { $0 as Error }
            .eraseToAnyPublisher()
    }
    
    //MARK: FETCH MOVIE DETAILS
    func fetchMovieDetail(id: Int, completion: @escaping (Result<MovieDetail, Error>) -> Void) {
        let url = "\(baseURL)\(id)"
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(bearerToken)"
        ]
        
        AF.request(url, headers: headers)
            .validate()
            .responseDecodable(of: MovieDetail.self) { response in
                switch response.result {
                case .success(let detail):
                    completion(.success(detail))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}
