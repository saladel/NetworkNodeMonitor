//
//  NetworkManager.swift
//  NetworkNodeMonitor
//
//  Created by Adewale Sanusi on 13/04/2026.
//

import Foundation

class NetworkService {
    
    nonisolated init() {}
    
    func fetchNodes() async throws -> [NetworkNodeModel] {
        let url = URL.networkNodeAPI.appending(path: .nodes)
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NNMError.invalidResponse
        }
        
        do {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode([NetworkNodeModel].self, from: data)
        } catch {
            throw NNMError.invalidData
        }
    }
}
