//
//  NNMModel.swift
//  NetworkNodeMonitor
//
//  Created by Adewale Sanusi on 12/04/2026.
//

import Foundation
import UIKit

struct NetworkNodeModel: Identifiable, Codable {
    let id: String
    let name: String
    let status: String
    let ip: String
    let uptime: String 
    
    var statusColor: UIColor {
        switch status.lowercased() {
        case "online":
            return .systemGreen
            
        case "offline":
            return .systemRed
            
        case "degraded":
            return .systemYellow
            
        default:
            return .systemBrown
        }
    }
    
    var networkIcon: UIImage? {
        switch status.lowercased() {
        case "online":
            return UIImage(systemName: "network")
            
        case "offline":
            return UIImage(systemName: "exclamationmark.triangle.fill")
            
        case "degraded":
            return UIImage(systemName: "network.slash")
            
        default:
            return UIImage(systemName: "network")
        }
    }
}
