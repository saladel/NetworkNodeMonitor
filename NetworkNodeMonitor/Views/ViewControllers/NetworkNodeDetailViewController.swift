//
//  NetworkNodeDetailViewController.swift
//  NetworkNodeMonitor
//
//  Created by Adewale Sanusi on 14/04/2026.
//

import UIKit

class NetworkNodeDetailViewController: UIViewController {
    
    private let node: NetworkNodeModel
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        
        stack.spacing = 16
        stack.alignment = .leading
        
        return stack
    }()
    
    init(node: NetworkNodeModel) {
        self.node = node
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureViewController()
        configureUI()
    }
    
    private func configureViewController() {
        view.backgroundColor = .systemBackground
        title = node.name
        
        navigationController?.navigationBar.largeTitleTextAttributes = [.foregroundColor: UIColor.label]
        navigationController?.navigationBar.titleTextAttributes = [.foregroundColor: UIColor.label]
        navigationController?.navigationBar.tintColor = .label
    }
    
    private func configureUI() {
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
        
        let nodeNameLabel = createDataLabel(title: "Name: ", value: node.name)
        let ipLabel = createDataLabel(title: "IP Address: ", value: node.ip)
        let uptimeLabel = createDataLabel(title: "Uptime: ", value: node.uptime)
        let statusStack = createStatusStack()
        
        stackView.addArrangedSubview(nodeNameLabel)
        stackView.addArrangedSubview(statusStack)
        stackView.addArrangedSubview(ipLabel)
        stackView.addArrangedSubview(uptimeLabel)
    }
    
    private func createDataLabel(title: String, value: String) -> UILabel {
        let label = UILabel()
        
        let titleAttributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 18, weight: .bold),
            .foregroundColor: UIColor.label
        ]
        
        let valueAttributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 18, weight: .light),
            .foregroundColor: UIColor.label
        ]
        
        let attributedString = NSMutableAttributedString(string: title, attributes: titleAttributes)
        let valueString = NSAttributedString(string: value, attributes: valueAttributes)
        
        attributedString.append(valueString)
        label.attributedText = attributedString
        label.numberOfLines = 0
        
        return label
    }
    
    private func createStatusStack() -> UIStackView {
        let statusStack = UIStackView()
        statusStack.axis = .horizontal
        statusStack.spacing = 6.5
        statusStack.alignment = .center
        
        let statusTitleLabel = UILabel()
        statusTitleLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        statusTitleLabel.textColor = .label
        statusTitleLabel.text = "Status: "
        
        let indicatorView = UIView()
        indicatorView.translatesAutoresizingMaskIntoConstraints = false
        indicatorView.backgroundColor = node.statusColor
        indicatorView.layer.cornerRadius = 8
        
        NSLayoutConstraint.activate([
            indicatorView.widthAnchor.constraint(equalToConstant: 16),
            indicatorView.heightAnchor.constraint(equalToConstant: 16)
        ])
        
        let statusValueLabel = UILabel()
        statusValueLabel.font = UIFont.systemFont(ofSize: 18, weight: .light)
        statusValueLabel.textColor = .label
        statusValueLabel.text = node.status
        
        statusStack.addArrangedSubview(statusTitleLabel)
        statusStack.addArrangedSubview(indicatorView)
        statusStack.addArrangedSubview(statusValueLabel)
        
        return statusStack
    }
}


#Preview("Network Node Detail") {
    let dummyNode = NetworkNodeModel(
        id: "1",
        name: "Alpha-Gateway",
        status: "degraded",
        ip: "192.168.1.1",
        uptime: "12d 4h"
    )
    
    let detailVC = NetworkNodeDetailViewController(node: dummyNode)
    
    UINavigationController(rootViewController: detailVC)
}
