//
//  ContentView.swift
//  CoreDataRelationship
//
//  Created by Orangebits iOS User on 05/12/25.
//

import SwiftUI
import CoreData
import SwiftUI
import CoreData

struct ContentView: View {
    @State var item = ["1 to 1", "1 to Many", "Many to Many"]
    var body: some View {
        NavigationView {
            VStack {
                List {
                    ForEach(item, id: \.self) { realtionShip in
                        VStack(alignment: .leading) {
                            switch realtionShip {
                            case "1 to 1":
                                NavigationLink(destination: OneToOne()) {
                                    Text("1 to 1")
                                }
                            case "1 to Many":
                                NavigationLink(destination: OneToMany()) {
                                    Text("1 to Many")
                                }
                            default:
                                NavigationLink(destination: OneToOne()) {
                                    Text("1 to 1")
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Persons")
        }
    }
    
}


#Preview {
    ContentView()
}
