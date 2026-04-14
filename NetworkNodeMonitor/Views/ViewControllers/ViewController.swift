//
//  ViewController.swift
//  NetworkNodeMonitor
//
//  Created by Adewale Sanusi on 12/04/2026.
//

import UIKit

class ViewController: UIViewController {
    
    private let viewModel = NetworkNodeViewModel()
    
    // Search Bar
    private let searchController = UISearchController(searchResultsController: nil)
    
    private let networkNodeTableView: UITableView = {
        let nntv = UITableView()
        nntv.translatesAutoresizingMaskIntoConstraints = false
        nntv.backgroundColor = .systemBackground
        nntv.showsVerticalScrollIndicator = false
        nntv.register(NetworkNodeCell.self, forCellReuseIdentifier: NetworkNodeCell.reuseID)
        return nntv
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureViewController()
        configureTableView()
        getDataFromViewModel()
        
        Task { await viewModel.loadNodes() }
    }
    
    func configureViewController() {
        view.backgroundColor = .systemBackground
        title = "Network Nodes"
        
        
        navigationController?.navigationBar.prefersLargeTitles = false
        
        searchController.searchBar.placeholder = "Search For a Network Node"
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchResultsUpdater = self
        
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
    }
    
    func configureTableView() {
        view.addSubview(networkNodeTableView)
        
        networkNodeTableView.delegate = self
        networkNodeTableView.dataSource = self
        networkNodeTableView.rowHeight = UITableView.automaticDimension
        networkNodeTableView.estimatedRowHeight = 80
        
        NSLayoutConstraint.activate([
            networkNodeTableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            networkNodeTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            networkNodeTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            networkNodeTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func getDataFromViewModel() {
        viewModel.onDataUpdated = { [weak self] in
            self?.networkNodeTableView.reloadData()
            self?.updateEmptyState()
        }
        
        viewModel.onError = { [weak self] errorMessage in
            self?.presentErrorAlert(message: errorMessage)
        }
    }
    
    
    private func updateEmptyState() {
        if viewModel.nodes.isEmpty {
            var config = UIContentUnavailableConfiguration.empty()
            
            config.image = UIImage(systemName: "network.slash")
            config.text = "No Network Nodes Found"
            config.secondaryText = "Try again later or check your connection."
            
            self.contentUnavailableConfiguration = config
        } else {
            self.contentUnavailableConfiguration = nil
        }
    }
    
    
    private func presentErrorAlert(message: String) {
        let alert = UIAlertController(
            title: "Something Went Wrong",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Got It", style: .default))
        present(alert, animated: true)
    }
}

extension ViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        guard let searchText = searchController.searchBar.text else { return }
        viewModel.filterNodes(with: searchText)
    }
}


extension ViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.nodes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: NetworkNodeCell.reuseID
        ) as! NetworkNodeCell
        
        let node = viewModel.nodes[indexPath.row]
        cell.set(node: node)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let tappedNode = viewModel.nodes[indexPath.row]
        
        let detailVC = NetworkNodeDetailViewController(node: tappedNode)
        
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
