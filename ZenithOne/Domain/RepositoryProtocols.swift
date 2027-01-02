//
//  RepositoryProtocols.swift
//  ZenithOne
//
//  Created by Md Imran Ali on 29/12/26.
//


 import Foundation
 
protocol AuthRepository: Sendable {
    func login(email: String, password: String) async throws ->  String
}

protocol AccountRepository: Sendable {
    func accounts() async throws -> [Account]
    func recentTransactions() async throws -> [Transaction]
}
