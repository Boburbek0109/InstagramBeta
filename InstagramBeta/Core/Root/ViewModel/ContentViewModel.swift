//
//  ContentViewModel.swift
//  InstagramBeta
//
//  Created by Bobur Sobirjanov on 5/5/25.
//

import Foundation
import FirebaseAuth
import Combine

class ContentViewModel: ObservableObject {
    
    private var service = AuthService.shared
    private var cancellables = Set<AnyCancellable>()
    
    @Published var userSession: FirebaseAuth.User?
    @Published var currentUser: User?
    
    init() {
        setupSubcribers()
    }
    
    func setupSubcribers() {
        service.$userSession.sink { [weak self] userSession in
            self?.userSession = userSession
        }
        .store(in: &cancellables)
        
        service.$currentUser.sink { [ weak self ] currentUser in
            self?.currentUser = currentUser
        }
        .store(in: &cancellables)
    }
}
