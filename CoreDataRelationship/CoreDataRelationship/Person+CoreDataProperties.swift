//
//  Person+CoreDataProperties.swift
//  CoreDataRelationship
//
//  Created by Orangebits iOS User on 05/12/25.
//
//

import Foundation
import CoreData


extension Person {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Person> {
        return NSFetchRequest<Person>(entityName: "Person")
    }

    @NSManaged public var name: String?
    @NSManaged public var add: Address?

}

extension Person : Identifiable {

}
