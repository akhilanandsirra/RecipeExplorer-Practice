//
//  NetworkError.swift
//  RecipeExplorer
//
//  Created by Akhil Anand Sirra on 26/11/26.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case invalidStatusCode(Int)
    case invalidData

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL."

        case .invalidResponse:
            return "Invalid server response."

        case .invalidStatusCode(let code):
            return "Request failed with status code \(code)."

        case .invalidData:
            return "Unable to decode the response."
        }
    }
}
