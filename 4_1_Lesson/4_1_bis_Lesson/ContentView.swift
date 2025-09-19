//
//  ContentView.swift
//  4_1_bis_Lesson
//
//  Created by Evgeny Mastepan on 18.09.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ContentViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                List(viewModel.facts) { fact in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(fact.fact)
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                    }
                    .padding(.vertical, 8)
                }
                .listStyle(InsetListStyle())
                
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
            .navigationTitle("Facts about Cats ;)")
        }
        .onAppear {
            viewModel.loadFacts()
        }
    }
}

#Preview {
    ContentView()
}


// authorization with header: "Authorization: Basic YourAuthStringHere"
// GET 'https://api.astronomyapi.com/api/v2/bodies'
// d13d319a-0174-4a80-a32a-f2e07b62513c
// bd7a8e8d024d3a3b27ac003c2954f5081aca5225a858744744ec7c2c4cf6f7d35ddd5eab1dc5c23a637f9323d27ee7be649c2cd82dc062984e209997e73a53c8859b570d20afe6874c4e10b1cb8d3f9d2c801ca1743fc1c533936c9e69867d5b14cd93cbbc8a7968b85c0c63d583cfc2
/*
 longitude
 Yes
 Longitude of the observer's location, as Float
 -84.39733
 
 latitude
 Yes
 Latitude of the observer's location, as Float
 33.775867
 
 elevation
 Yes
 Elevation from the sea in Meters as Number
 50
 
 from_date / fromDate
 Yes
 Starting date as Date. When doing a GET request from_date must be used.
 2018-12-20
 
 to_date / toDate
 Yes
 Ending date as Date. When doing a GET request to_date must be used.
 2018-12-22
 
 time
 Yes
 Observer's time as Time
 08:00:00
 */
