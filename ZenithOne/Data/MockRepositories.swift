//
//  MockRepositories.swift
//  ZenithOne
//
//  Created by Md Imran Ali on 02/01/27.
//

import Foundation



struct MockRepositories: AuthRepository {
    func login(email: String, password: String) async throws -> String {
        try await Task.sleep(for: .seconds(1))
        guard email.contains("@"), password.count >= 6 else {
            throw AppError.invalidCredentials
        }
        return "Imran"
    }
    
    
}

struct MockAccountRepositories: AccountRepository {
    func accounts() async throws -> [Account] {
        try await Task.sleep(for: .milliseconds(600))
        return [Account(id: UUID(), name: "Savings ••4821", balance: 184_520),Account(id: UUID(), name: "Current ••9034", balance: 42_310)]
    }
    
    func recentTransactions() async throws -> [Transaction] {
        try await Task.sleep(for: .milliseconds(600))
                return [
                    Transaction(id: UUID(), title: "UPI — Swiggy",
                                date: .now.addingTimeInterval(-3_600), amount: -642),
                    Transaction(id: UUID(), title: "Salary",
                                date: .now.addingTimeInterval(-86_400), amount: 98_000),
                    Transaction(id: UUID(), title: "UPI — Metro Card",
                                date: .now.addingTimeInterval(-172_800), amount: -500)
                ]
    }
    
    
}
