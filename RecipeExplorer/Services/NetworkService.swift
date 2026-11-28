//
//  NetworkService.swift
//  RecipeExplorer
//
//  Created by Akhil Anand Sirra on 26/11/26.
//

import Foundation

protocol NetworkServiceProtocol {
    func getData<T: Decodable>(for type: T.Type, endPoint: String) async throws -> T
}

struct NetworkService: NetworkServiceProtocol {

    func getData<T: Decodable>(for type: T.Type, endPoint: String) async throws -> T {

        guard let url = URL(string: endPoint) else {
            throw NetworkError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let response = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard (200..<300).contains(response.statusCode) else {
            throw NetworkError.invalidStatusCode(response.statusCode)
        }

        do {
            return try JSONDecoder().decode(type, from: data)
        } catch {
            throw NetworkError.invalidData
        }
    }
}
