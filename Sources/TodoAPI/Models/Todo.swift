//
//  Todo.swift
//  TodoAPI
//
//  Created by Goutham Das T on 18/11/25.
//

import Vapor

struct Todo: Content {
    var id: UUID?
    var title: String
    var isCompleted: Bool
    
    init(id: UUID? = nil, title: String, isCompleted: Bool) {
        self.id = id ?? UUID()
        self.title = title
        self.isCompleted = isCompleted
    }
}
