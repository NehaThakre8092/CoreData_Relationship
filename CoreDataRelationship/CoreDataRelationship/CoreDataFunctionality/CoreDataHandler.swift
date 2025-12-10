//
//  CoreDataHandler.swift
//  CoreDataRelationship
//
//  Created by Orangebits iOS User on 05/12/25.
//

import Foundation
import CoreData

class CoreDataHandler {
    static let shared = CoreDataHandler()
    private var context: NSManagedObjectContext
    
    private init() {
        self.context = PersistenceController.shared.container.viewContext
    }
    
    //Oe to One
    func addPersonWithAddress(name:String, address:String) {
        let p = Person(context: context)
        p.name = name
        
        let a = Address(context: context)
        a.city = address
        
        p.add = a        
        save()
        
    }
    
    func fetchPersonWithAddress() -> [Person] {
        let request: NSFetchRequest<Person> = Person.fetchRequest()
        do {
            return try context.fetch(request)
        } catch {
            print("Fetching Failed with error: \(error)")
            return []
        }
    }
    
    func deletePerson(person: Person){
        context.delete(person)
        save()
    }
    
    func updatePersonWithAddress(person: Person, editName: String, editAddress: String) {
        person.name = editName
        person.add?.city = editAddress
        save()
    }

    
    //One to Many
    
    func addClgWithEmployee(clgName: String) {
        let d = College(context: context)
        d.id = UUID()
        d.name = clgName

        save()
    }
    
    func addStdForCLg(studName: String, clgName: String) {
       print(studName, clgName)
    }
    
    func save() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Saving failed with error: \(error)")
            }
        }
    }
    

    func addStdForCLg(studentName: String, college: College) {
        let student = Student(context: context)
        student.fullName = studentName
       save()
    }
}
