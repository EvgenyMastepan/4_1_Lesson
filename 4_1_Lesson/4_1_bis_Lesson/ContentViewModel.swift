//
//  ContentViewModel.swift
//  4_1_bis_Lesson
//
//  Created by Evgeny Mastepan on 19.09.2025.
//

import Foundation
import Combine

class ContentViewModel: ObservableObject {
    @Published var facts: [CatFact] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    func loadFacts() {
        isLoading = true
        errorMessage = nil
        
        NetworkService.shared.fetchFacts { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                switch result {
                case .success(let facts):
                    self?.facts = facts
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    print("❌ Ошибка: \(error.localizedDescription)")
                }
            }
        }
    }
}
