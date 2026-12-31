//: Playground - noun: a place where people can play

import UIKit



enum EncryptionError: ErrorType {
    case empty//(String)
    case short//(String)
}

func encryptString(word: String, password: String) throws -> String {
    guard password.characters.count > 0 else { throw EncryptionError.empty }
    guard password.characters.count >= 5 else { throw EncryptionError.short }
    
    return String(word.characters.reverse())
}

do {
    let reversedWord = try(encryptString("Coooooooooool", password: ""))
    print(reversedWord)
} catch EncryptionError.empty {
    print("Password field must not be blank")
} catch EncryptionError.short {
    print("Your password is too short")
}
