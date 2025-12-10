//
//  Student+CoreDataProperties.swift
//  CoreDataRelationship
//
//  Created by Orangebits iOS User on 09/12/25.
//
//

import Foundation
import CoreData


extension Student {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Student> {
        return NSFetchRequest<Student>(entityName: "Student")
    }

    @NSManaged public var fullName: String?
    @NSManaged public var college: College?

}

extension Student : Identifiable {

}
