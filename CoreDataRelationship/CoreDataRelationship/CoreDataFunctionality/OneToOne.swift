//
//  OneToOne.swift
//  CoreDataRelationship
//
//  Created by Orangebits iOS User on 08/12/25.
//

import SwiftUI

struct OneToOne: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Person.name, ascending: true)],
        animation: .default
    )
    private var persons: FetchedResults<Person>
    
    @State private var name: String = ""
    @State private var address: String = ""
    
    @State private var editName: String = ""
    @State private var editAddress: String = ""
    @State private var selectedPerson: Person?
    @State private var showEditView: Bool = false
    
    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("Name", text: $name)
                    TextField("Address", text: $address)
                }
                .padding()
                
                Button("Add") {
                    CoreDataHandler.shared.addPersonWithAddress(name: name, address: address)
                    name = ""
                    address = ""
                }
                
                List {
                    ForEach(persons, id: \.self) { person in
                        
                        VStack(alignment: .leading) {
                            Text("Name:- \(person.name ?? "No Name")")
                            Text("Address:- \(person.add?.city ?? "No Address")")
                        }
                        .swipeActions(edge: .trailing) {
                            
                            Button {
                                OpenEdit(person)
                            } label: {
                                Label("Edit", systemImage: "pencil")
                            }
                            .tint(.blue)
                            
                            Button(role: .destructive) {
                                CoreDataHandler.shared.deletePerson(person: person)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
            }
            .navigationTitle("Persons")
        }.sheet(isPresented: $showEditView) {
            NavigationView {
                Form {
                    TextField("Name", text: $editName)
                    TextField("Address", text: $editAddress)
                }
                .navigationTitle("Edit Person")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") { showEditView = false }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Update") {
                            guard let person = selectedPerson else { return }
                            CoreDataHandler.shared.updatePersonWithAddress(person: person, editName: editName, editAddress: editAddress)
                            
                            showEditView = false
                        }
                    }
                }
            }
        }
    }
    
    func OpenEdit(_ person: Person) {
        self.selectedPerson = person
        editName = selectedPerson?.name ?? ""
        editAddress = selectedPerson?.add?.city ?? ""
        showEditView = true
    }
}

#Preview {
    OneToOne()
}
