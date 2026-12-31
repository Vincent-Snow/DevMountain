//: Playground - noun: a place where people can play

class Person {
    private var ageChangeCount = 0
    
    let name: String
    var age: Int? {
        willSet {
            
            if ageChangeCount >= 3 {
                print("Too many age changes. Ask your parents.")
            } else if age >= 21 {
                print("\(name), you are old enough")
            } else {
                print("\(name) you are not old enough")
            }
        }
        didSet {
            if age != oldValue {
                ageChangeCount++
                print("\(name) has changed their name \(ageChangeCount) times")
            }
            
        }
        
    }
    
    
    init(name:String) {
        
        self.name = name
    }
    
    
}

let vince = Person(name: "Vince")
vince.age = 14
vince.age = 20
vince.age = 21
vince.age = 100
vince.age = 1