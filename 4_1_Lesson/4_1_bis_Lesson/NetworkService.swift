//
//  NetworkService.swift
//  4_1_bis_Lesson
//
//  Created by Evgeny Mastepan on 19.09.2025.
//

import Foundation

class NetworkService {
    static let shared = NetworkService()
    
    private init() {}
    
    func fetchFacts(completion: @escaping (Result<[CatFact], Error>) -> Void) {
        var urlComponent = URLComponents()
        urlComponent.scheme = "https"
        urlComponent.host = "catfact.ninja"
        urlComponent.path = "/facts"
        
        urlComponent.queryItems = [
            URLQueryItem(name: "limit", value: Secrets.limits)
        ]
        
        guard let url = urlComponent.url else {
            completion(.failure(NetworkError.invalidURL))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error {
                completion(.failure(error))
                return
            }
            
            guard let data else {
                completion(.failure(NetworkError.noData))
                return
            }
            
            do {
                // Сначала посмотрим что пришло
                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                    print("📋 Полный JSON: \(json)")
                    if let dataArray = json["data"] as? [[String: Any]] {
                        print("🐱 Первый факт: \(dataArray.first ?? [:])")
                    }
                }
                
                // Затем пробуем декодировать
                let response = try JSONDecoder().decode(CatFactsResponse.self, from: data)
                completion(.success(response.data))
            } catch {
                print("❌ Детальная ошибка: \(error)")
                completion(.failure(error))
            }
        }.resume()
    }
}
