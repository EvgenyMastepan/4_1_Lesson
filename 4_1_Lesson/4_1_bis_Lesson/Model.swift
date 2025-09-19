//
//  Model.swift
//  4_1_bis_Lesson
//
//  Created by Evgeny Mastepan on 18.09.2025.
//

import Foundation


struct CatFactsResponse: Codable {
    let data: [CatFact]
    
    private enum CodingKeys: String, CodingKey {
        case data
    }
    
    // Делаем сложную фигню, чтобы игнорировались все прочие поля в JSON, кроме нужных нам.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        data = try container.decode([CatFact].self, forKey: .data)
    }
}

struct CatFact: Codable, Identifiable {
    var id: String { fact } // Делаем аутентификатор из строки фактов. Чисто чтобы не было ошибки протокола.
    let fact: String
    let length: Int
}
