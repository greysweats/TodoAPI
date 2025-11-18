import Vapor

func routes(_ app: Application) throws {
    app.get { req async in
        "Welcome to the Todo API!"
    }

    app.get("hello") { req async -> String in
        "Hello, world!"
    }
    
    let storage = TodoStorage()
    try app.register(collection: TodoController(storage: storage))
}
