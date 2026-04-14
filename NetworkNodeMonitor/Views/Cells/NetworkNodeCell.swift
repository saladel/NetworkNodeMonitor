//
//  NetworkNodeCell.swift
//  NetworkNodeMonitor
//
//  Created by Adewale Sanusi on 12/04/2026.
//

import UIKit

class NetworkNodeCell: UITableViewCell {
    
    static let reuseID = "NetworkNodeCell"
    
    let iconImageView = NNMImageIcon(frame: .zero)
    let networkNameLabel = NNMNetworkNameLabel(textAlignment: .left, fontSize: 16)
    let networkStatusLabel = NNMNetworkStatusLabel(textAlignment: .left, fontSize: 14)
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configure()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func set(node: NetworkNodeModel) {
        iconImageView.image = node.networkIcon
        iconImageView.tintColor = node.statusColor
        iconImageView.layer.opacity = 0.5
        
        networkNameLabel.text = node.name
        
        networkStatusLabel.text = node.status
        networkStatusLabel.textColor = node.statusColor
    }
    
    private func configure() {
        contentView.addSubview(iconImageView)
        contentView.addSubview(networkNameLabel)
        contentView.addSubview(networkStatusLabel)
        
        accessoryType = .disclosureIndicator
        let padding: CGFloat = 12
        
        
        NSLayoutConstraint.activate([
            // Icon Constraints
            iconImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: padding),
            iconImageView.heightAnchor.constraint(equalToConstant: 60),
            iconImageView.widthAnchor.constraint(equalToConstant: 60),
            iconImageView.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -padding),
            
            // Name Label Constraints
            networkNameLabel.topAnchor.constraint(equalTo: iconImageView.topAnchor, constant: 8),
            networkNameLabel.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: padding),
            networkNameLabel.trailingAnchor.constraint(equalTo: contentView .trailingAnchor, constant: -padding),
            networkNameLabel.heightAnchor.constraint(equalToConstant: 20),
            
            // Status Label Constraints
            networkStatusLabel.topAnchor.constraint(equalTo: networkNameLabel.bottomAnchor, constant: 4),
            networkStatusLabel.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: padding),
            networkStatusLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -padding),
            networkStatusLabel.heightAnchor.constraint(equalToConstant: 20)
        ])
    }
}


#Preview("Network Node Cell") {
    {
        let cell = NetworkNodeCell(style: .default, reuseIdentifier: NetworkNodeCell.reuseID)
        
        let dummyNode = NetworkNodeModel(
            id: "1",
            name: "Alpha-Gateway",
            //status: "Offline",
            status: "degraded",
            ip: "192.168.1.1",
            uptime: "12d 4h"
        )
        
        cell.set(node: dummyNode)
        
        return cell
    }()
}
