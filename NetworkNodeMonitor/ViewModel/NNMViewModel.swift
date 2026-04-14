//
//  NNMViewModel.swift
//  NetworkNodeMonitor
//
//  Created by Adewale Sanusi on 13/04/2026.
//

import Foundation

@MainActor
class NetworkNodeViewModel {
    
    private let networkService: NetworkService
    private var allNetworkNodes: [NetworkNodeModel] = []
    
    var nodes: [NetworkNodeModel] = []
    var errorMessage: String?
    var onDataUpdated: (() -> Void)?
    var onError: ((String) -> Void)?
    
    init(networkService: NetworkService = NetworkService()) {
        self.networkService = networkService
    }
    
    func loadNodes() async {
        do {
            let fetchedNodes = try await networkService.fetchNodes()
            allNetworkNodes = fetchedNodes
            nodes = fetchedNodes
            onDataUpdated?()
        } catch {
            nodes = []
            onDataUpdated?()
            onError?(NNMError.unableToComplete.rawValue)
        }
    }
    
    func filterNodes(with query: String) {
        if query.trimmingCharacters(in: .whitespaces).isEmpty {
            nodes = allNetworkNodes
        } else {
            nodes = allNetworkNodes.filter {
                $0.name.lowercased().contains(query.lowercased()) ||
                $0.status.lowercased().contains(query.lowercased())
            }
        }
        onDataUpdated?()
    }
}
