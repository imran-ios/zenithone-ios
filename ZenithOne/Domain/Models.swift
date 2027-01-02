//
//  Models.swift
//  ZenithOne
//
//  Created by Md Imran Ali on 29/12/26.
//

import Foundation


struct Account: Identifiable, Equatable, Sendable {
    let id: UUID
    let name: String
    let balance: Decimal
}

struct Transaction: Identifiable, Equatable, Sendable {
    let id: UUID
    let title: String
    let date: Date
    let amount: Decimal
}
