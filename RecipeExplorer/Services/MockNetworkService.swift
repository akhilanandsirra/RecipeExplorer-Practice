//
//  MockNetworkService.swift
//  RecipeExplorer
//
//  Created by Akhil Anand Sirra on 27/11/26.
//

// Unit testing
import Foundation

struct MockNetworkService: NetworkServiceProtocol {

    let data: Data

    func getData<T: Decodable>(for type: T.Type, endPoint: String) async throws -> T {
        try JSONDecoder().decode(type, from: data)
    }
}
