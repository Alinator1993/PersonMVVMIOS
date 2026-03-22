//
//  ContentView.swift
//  PersonMVVM
//
//  Created by Allan Ntaate on 3/22/26.
//

import SwiftUI

struct PersonListView: View {
    @StateObject var personViewModel = PersonListViewModel()
    var body: some View {
        NavigationStack{
            VStack {
                List(personViewModel.personList){ person in
                    NavigationLink{
                        PersonDetails()
                    }label:{
                        PersonCell(person:person)
                    }
                }
            }
            .task{
                    await personViewModel.fetchDigimonList()
            }
        }
    }
}

#Preview {
    PersonListView()
}
