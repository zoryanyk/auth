import Foundation
import CryptoKit

var users: [String:String] = [:]

func signup() {
    let username: String = try! readInput()
    let password: String = try! readInput(isUsername: false)
    var isPasswordValid = validatePassword(password:password)
    if !validatePassword(password:password).isEmpty {
        
    }
}

func login() {
    
}

func readInput(isUsername : Bool = true) throws -> String {
    print("enter \( isUsername ? "username" : "password" ):")
    
    let input = readLine()
    guard let userinput = input, !userinput.isEmpty else {
        throw NSError(domain: "error", code: 1)
    }
    return userinput
}

func validatePassword(password : String) -> [String] {
    var errors : [String] = []
    if password.count < 8 {
        errors.append("Password less than 8 characters")
    }
    
    var hasUppercase = false
    for letter in password {
        if letter.isUppercase {
            hasUppercase = true
            break
        }
    }
    
    if !hasUppercase {
        errors.append("Has no capital letter")
    }
    
    var hasNumber = false
    for letter in password {
        if letter.isNumber {
            hasNumber = true
            break
        }
    }
    
    if !hasNumber {
        errors.append("No numbers")
    }
    
    return errors
}
