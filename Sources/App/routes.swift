import Vapor

func routes(_ app: Application) throws {
    app.get { req async throws in
        try await req.view.render("index")
    }

    /* 
     За замовчуванням сервер знаходиться на http://127.0.0.1:8080 (або http://localhost:8080)
     Ви працюєте в межах ЛИШЕ цього метода.
     У вас є код, який отримує параметри із запиту і повертає відповідь, решта за вами 😉

     Зверніть увагу, що сервер не має бути вразливим до неправильних запитів.
     Аварійне завершення роботи сервера — груба помилка.

     У разі виникнення проблеми "No template found for index", загляньте сюди:
     https://docs.vapor.codes/getting-started/xcode/#custom-working-directory
     */
    app.post("validate") { req in
        let firstName = try! req.content.get(String.self, at: "first_name")
        let lastName = try! req.content.get(String.self, at: "last_name")
        let birthYear = try! req.content.get(Int.self, at: "birth_year")
        let passCode = try! req.content.get(Int.self, at: "code")

        return false ? Response(status: .ok) : Response(status: .unprocessableEntity)
    }
}
