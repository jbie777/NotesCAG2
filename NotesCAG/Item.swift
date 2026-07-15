//
//  Item.swift
//  NotesCAG
//
//  Created by Katharina Suarez Mosquera on 15.07.26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
