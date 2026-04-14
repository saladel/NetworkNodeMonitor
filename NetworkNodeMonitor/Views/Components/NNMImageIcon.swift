//
//  NNMImageIcon.swift
//  NetworkNodeMonitor
//
//  Created by Adewale Sanusi on 12/04/2026.
//

import UIKit

class NNMImageIcon: UIImageView {
    let placeholderImage = UIImage(systemName: "network")
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func configure() {
        layer.cornerRadius = 10
        clipsToBounds = true
        image = placeholderImage
        
        translatesAutoresizingMaskIntoConstraints = false
        contentMode = .scaleAspectFit
    }
}
