//
//  TodoController.swift
//  TodoAPI
//
//  Created by Goutham Das T on 18/11/25.
//

import Vapor

struct TodoController: RouteCollection {
    let storage: TodoStorage
    
    func boot(routes: any RoutesBuilder) throws {
        let todos = routes.grouped("api", "todos")
        
        todos.get(use: index)
        todos.get(":id", use: show)
        todos.post(use: create)
        todos.put(":id", use: update)
        todos.delete(":id", use: delete)
    }
    
    // GET /api/todos
    func index(req: Request) async throws -> [Todo] {
        await storage.getAll()
    }
    
    // GET /api/todos/:id
    func show(req: Request) async throws -> Todo {
        guard let id = req.parameters.get("id", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Invalid ID")
        }
        
        guard let todo = await storage.get(id: id) else {
            throw Abort(.notFound, reason: "Todo not found")
        }
        
        return todo
    }
    
    func create(req: Request) async throws -> Todo {
        let todo = try req.content.decode(Todo.self)
        return await storage.create(todo)
    }
    
    func update(req: Request) async throws -> Todo {
        guard let id = req.parameters.get("id", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Invalid ID")
        }
        
        let updatedTodo = try req.content.decode(Todo.self)
        
        guard let todo = await storage.update(id: id, updatedTodo) else {
            throw Abort(.notFound, reason: "Todo not found")
        }
        
        return todo
    }
    
    func delete(req: Request) async throws -> HTTPStatus {
        guard let id = req.parameters.get("id", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Invalid ID")
        }
        
        let deleted = await storage.delete(id: id)
        
        guard deleted else {
            throw Abort(.notFound, reason: "Todo not found")
        }
        
        return .noContent
    }
}
