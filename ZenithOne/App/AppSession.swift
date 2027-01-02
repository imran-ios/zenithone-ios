//
//  AppSession.swift
//  ZenithOne
//
//  Created by Md Imran Ali on 02/01/27.
//

import Observation

@MainActor
@Observable
final class AppSession {
    var userName: String?
    var isLoggedIn: Bool { userName != nil }
    func logout() { userName = nil }
}
