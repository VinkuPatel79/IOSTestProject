//
//  APIManger.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation


protocol APIManagerProtocol {
    func send<T: APIRequest>(_ request: T) async throws -> T.Response
    
}

final class APIManager : APIManagerProtocol {
    static let shared = APIManager()
    
    private lazy var urlSession: URLSession = {
        let configuration = URLSessionConfiguration.default
        return URLSession(configuration: configuration)
    }()
    
    func send<T: APIRequest>(_ request: T) async throws -> T.Response {
        
        let urlRequest = try request.asURLRequest()
        let (data, response): (Data, URLResponse)
        let startTime = Date()

        do {
            (data, response) = try await urlSession.data(for: urlRequest)
            let responseTime = Date().timeIntervalSince(startTime)
            debugPrint(" Path: \(urlRequest.url?.path ?? "N/A") - Response time: \(String(format: "%.3f", responseTime))s")
        } catch {
            debugPrint("\(error)")
            throw APIError.urlSessionError(error)
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        if (400...429).contains(httpResponse.statusCode) {
            debugPrint(urlRequest)
            debugPrint(urlRequest.url?.absoluteString ?? "")
            throw APIError.serverError(statusCode: httpResponse.statusCode, data: data)
        }
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw APIError.serverError(statusCode: httpResponse.statusCode, data: data)
        }
        
        
        do {
            return try JSONDecoder().decode(T.Response.self, from: data)
        } catch let decodingError {
            debugPrint("Decoding error: \(decodingError)")
            throw APIError.decodingError(decodingError, data: data)
        }
    }
    
}
