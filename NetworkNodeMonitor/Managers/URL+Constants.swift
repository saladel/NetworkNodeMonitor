//
//  URL+Constants.swift
//  NetworkNodeMonitor
//
//  Created by Adewale Sanusi on 13/04/2026.
//

import Foundation

extension URL {
    public static var networkNodeAPI: URL {
        guard
            let urlString = Bundle.main.infoDictionary?["BASE_URL"] as? String,
            let url = URL(string: urlString)
        else {
            fatalError("BASE_URL not set correctly")
        }
        return url
    }
}

enum UrlPath: String {
    case nodes
}

extension URL {
    func appending(path: UrlPath) -> URL {
        self.appending(path: path.rawValue)
    }
}
