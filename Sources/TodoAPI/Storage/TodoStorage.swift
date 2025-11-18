//
//  TodoStorage.swift
//  TodoAPI
//
//  Created by Goutham Das T on 18/11/25.
//

import Vapor

actor TodoStorage {
    private var todos: [UUID: Todo] = [:]
    
    func getAll() -> [Todo] {
        Array(todos.values)
    }
    
    func get(id: UUID) -> Todo? {
        todos[id]
    }
    
    func create(_ todo: Todo) -> Todo {
        var newTodo = todo
        if newTodo.id == nil {
            newTodo.id = UUID()
        }
        self.todos[newTodo.id!] = newTodo
        return newTodo
    }
    
    func update(id: UUID, _ todo: Todo) -> Todo? {
        guard todos[id] != nil else { return nil }
        var updatedTodo = todo
        updatedTodo.id = id
        todos[id] = updatedTodo
        return updatedTodo
    }
    
    func delete(id: UUID) -> Bool {
        todos.removeValue(forKey: id ) != nil
    }
}
