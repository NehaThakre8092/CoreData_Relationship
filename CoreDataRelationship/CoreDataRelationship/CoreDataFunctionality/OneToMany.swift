//
//  OneToMany.swift
//  CoreDataRelationship
//
//  Created by Orangebits iOS User on 08/12/25.
//

import SwiftUI
import CoreData

struct OneToMany: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \College.name, ascending: true)],
        animation: .default
    )
    private var colleges: FetchedResults<College>
    
    @State private var clgName: String = ""
    @State private var addStudentName: String = ""
    
    @State private var selectedCollege: College?
    @State private var showEditView: Bool = false
    
    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("Add College Name", text: $clgName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .padding()
                
                Button("Add") {
                    guard !clgName.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                    CoreDataHandler.shared.addClgWithEmployee(clgName: clgName)
                    clgName = ""
                }
                .padding(.bottom, 8)
                
                List {
                    ForEach(colleges, id: \.objectID) { clg in
                        HStack {
                            VStack(alignment: .leading) {
                                Text("College Name: \(clg.name ?? "No Name")")
                                    .font(.headline)
                                
                               
                                if let students = clg.student?.allObjects as? [Student] {
                                    ForEach(students) { std in
                                        Text(" - \(std.fullName ?? "")")
                                            .foregroundColor(.gray)
                                    }
                                }
                                
                            }
                            Spacer()
                        }
                        .contentShape(Rectangle())
                        .swipeActions(edge: .trailing) {
                            Button {
                                self.selectedCollege = clg
                            } label: {
                                Label("Add Student", systemImage: "person.badge.plus")
                            }
                            .tint(.blue)
                            
                            Button(role: .destructive) {
                                deleteCollege(clg)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
            }
            .navigationTitle("One to Many")
        }
        .sheet(item: $selectedCollege) { college in
            AddStudentSheet(selectedCollege: college, addStudentName: $addStudentName)
        }
        
    }
    
    func saveStudentForSelectedCollege() {
        guard let clg = selectedCollege else { return }
        CoreDataHandler.shared.addStdForCLg(studentName: addStudentName, college: clg)
        addStudentName = ""
        selectedCollege = nil
        showEditView = false
    }
    
    func deleteCollege(_ clg: College) {
        viewContext.delete(clg)
        do {
            try viewContext.save()
        } catch {
            print("Delete error:", error)
        }
    }
}


#Preview {
    OneToMany()
}


struct AddStudentSheet: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    var selectedCollege: College
    @Binding var addStudentName: String
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("College")) {
                    Text(selectedCollege.name ?? "")
                        .font(.title3)
                        .bold()
                }
                
                Section(header: Text("Student Name")) {
                    TextField("Enter Student Name", text: $addStudentName)
                }
            }
            .navigationTitle("Add Student")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        
                        let student = Student(context: viewContext)
                        student.fullName = addStudentName
                        student.college = selectedCollege
                        
                        try? viewContext.save()
                        addStudentName = ""
                        dismiss()
                    }
                }
            }
        }
    }
}
