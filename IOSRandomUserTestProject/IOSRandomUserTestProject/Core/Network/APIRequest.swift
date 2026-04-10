//
//  APIRequest.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation

//MARK: - APIRequest
protocol APIRequest {
    associatedtype Response: Decodable
    
    var baseURL: String { get }
    var path: String { get }
    var method: HTTPSMethod { get }
    var headers: [String: String] { get }
    var query: [String: String]? { get }
    var body: EncodableBody? { get }

    func asURLRequest() throws -> URLRequest
}

extension APIRequest {
    var headers: [String: String] { [:] }
    var query: [String: String]? { nil }
    var body: EncodableBody? { nil }
    
    // MARK: - Universal Encrypted Body Handler
    func encodedRequestBody() throws -> Data? {
        guard let body = self.body else { return nil }

        // Fallback: Standard JSON encoding (no encryption)
        return try JSONEncoder().encode(body)
    }

    // MARK: - Generic URLRequest Constructor
    func asURLRequest() throws -> URLRequest {
        var components = URLComponents(string: baseURL + path)
        if let query = query {
            components?.queryItems = query.map { URLQueryItem(name: $0.key, value: $0.value) }
        }

        guard let url = components?.url else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.setValue("application/json-patch+json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        headers.forEach { request.setValue($1, forHTTPHeaderField: $0) }
        if let bodyData = try self.encodedRequestBody(), method != .GET {
            request.httpBody = bodyData
        }
        
        return request
    }

}

//MARK: - APIError
enum APIError: LocalizedError {
    case noInternet
    case requestFailed(path: String, statusCode: Int, message: String)
    case invalidURL
    case invalidResponse
    case decodingError(Error,data: Data?)
    case serverError(statusCode: Int, data: Data?)
    case httpError(statusCode: Int, message: String?)
    case gcAPIError(summary: String, detail: String, statusCode: Int)
    case missingCredentials
    case urlSessionError(Error)
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .noInternet:
            return "No Network!"
        case .requestFailed(let path, let code, let message):
            return "\(path) returned \(code): \(message)"
        case .invalidURL:
            return "Invalid URL."
        case .invalidResponse:
            return "Invalid response from server."
        case .decodingError(let err, let data):
            return "Decoding error: \(err.localizedDescription)"
        case .serverError(let status, let data):
            return "Server returned status \(status). \(data.flatMap { String(data: $0, encoding: .utf8) } ?? "")"
        case .httpError(let statusCode, let message):
            if let message, !message.isEmpty {
                return message
            }
            return "Server rejected the close request (HTTP \(statusCode))."
        case .gcAPIError(summary: let summary, detail: let detail, statusCode: let statusCode):
            return "GoCardless Platform API warning  (\(statusCode)).\n\n\(summary).\n\(detail).\n"
        case .missingCredentials:
            return "Missing credentials."
        case .urlSessionError(let err):
            return "Network error: \(err.localizedDescription)"
        case .unknown:
            return "Unknown error."
       
        }
    }
}

//MARK: - HTTPMethod

enum HTTPSMethod: String {
    case GET, POST, PUT, DELETE
}

//MARK: - body
enum EncodableBody: Encodable {
    case raw(Int)
    case string(String)
    case object([String: Encodable])
    
    func encode(to encoder: Encoder) throws {
        switch self {
        case .raw(let value):
            try value.encode(to: encoder)
        case .string(let value):
            try value.encode(to: encoder)
        case .object(let dict):
            var container = encoder.container(keyedBy: DynamicCodingKey.self)
            for (key, value) in dict {
                let codingKey = DynamicCodingKey(stringValue: key)
                try value.encode(to: container.superEncoder(forKey: codingKey))
            }
        }
        
        struct DynamicCodingKey: CodingKey {
            var stringValue: String
            init(stringValue: String) { self.stringValue = stringValue }
            var intValue: Int? { nil }
            init?(intValue: Int) { return nil }
        }
        
    }
}
