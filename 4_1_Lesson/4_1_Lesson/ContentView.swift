//
//  ContentView.swift
//  4_1_Lesson
//
//  Created by Evgeny Mastepan on 17.09.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ContentViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                List(viewModel.users) { user in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(user.name)
                            .font(.headline)
                        Text(user.email)
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                        Text("\(user.address.street), \(user.address.suite),  \(user.address.city)")
                            .font(.caption)
                    }
                    .padding(.vertical, 8)
                }
                .listStyle(PlainListStyle())
                
                if viewModel.isLoading {
                    ProgressView("Загрузка...")
                        .scaleEffect(1.5)
                }
                
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundStyle(.white)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(10)
                }
            }
            .navigationTitle("Пользователи")
            .navigationBarItems(trailing: Button("Обновить") {
                viewModel.loadUsers()
            })
        }
        .onAppear {
            viewModel.loadUsers()
        }
    }
}

#Preview {
    ContentView()
}
