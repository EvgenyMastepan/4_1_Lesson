//
//  ContentViewModel.swift
//  4_1_Lesson
//
//  Created by Evgeny Mastepan on 18.09.2025.
//

import Foundation
import Combine

class ContentViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    func loadUsers() {
        isLoading = true
        errorMessage = nil
        
        NetworkService.shared.fetchUsers { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                switch result {
                case .success(let users):
                    self?.users = users
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    print("❌ Ошибка: \(error.localizedDescription)")
                }
            }
        }
    }
}

