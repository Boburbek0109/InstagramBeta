//
//  LoginViewModel.swift
//  InstagramBeta
//
//  Created by Bobur Sobirjanov on 5/5/25.
//

import Foundation

class LoginViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    
    func signIn() async throws {
        try await AuthService.shared.login(withEmail: email, password: password)
    }
}
