//
//  Address+CoreDataProperties.swift
//  CoreDataRelationship
//
//  Created by Orangebits iOS User on 05/12/25.
//
//

import Foundation
import CoreData


extension Address {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Address> {
        return NSFetchRequest<Address>(entityName: "Address")
    }

    @NSManaged public var city: String?
    @NSManaged public var plotNo: Int16
    @NSManaged public var person: Person?

}

extension Address : Identifiable {

}
