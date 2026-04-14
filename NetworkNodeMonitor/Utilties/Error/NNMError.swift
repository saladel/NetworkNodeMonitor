//
//  NNMError.swift
//  NetworkNodeMonitor
//
//  Created by Adewale Sanusi on 12/04/2026.
//

import Foundation

enum NNMError: String, Error {
    case unableToComplete = "Unable to complete your request. Please check your internet connection."
    case invalidResponse = "Invalid response from the server. Please try again."
    case invalidData = "The data received from the server was invalid. Please try again."
}
