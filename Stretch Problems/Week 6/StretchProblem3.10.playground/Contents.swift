//: Playground - noun: a place where people can play
import Foundation

func biggestWord(sentence: String) -> String {
    let wordArray = sentence.componentsSeparatedByCharactersInSet(NSCharacterSet.punctuationCharacterSet()).joinWithSeparator("").componentsSeparatedByCharactersInSet(NSCharacterSet.whitespaceCharacterSet()).filter { !$0.isEmpty }
   
   let sortedWordArray = wordArray.sort { $0.characters.count > $1.characters.count }

    return sortedWordArray[0]
}

biggestWord("hey theree my name is vince")
biggestWord("yo cool dawg, this is  sentence.")