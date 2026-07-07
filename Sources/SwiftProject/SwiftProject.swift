// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

class Person{
    private(set) var name: String
    private(set) var age: UInt
    private(set) var uniqueId: String
    
    init(name: String,age:UInt,uniqueId: String){
        self.name = name
        self.age = age
        self.uniqueId = uniqueId
    }
    
    convenience init(babyName: String,id uniqueId: String){
        self.init(name:babyName,age:0,uniqueId: uniqueId)
    }
    
    func changeName(to newName: String){
        self.name = newName
    }
    func changeAge(to newAge: UInt){
        self.age = newAge
    }
    func increaseAge(by years: UInt){
        self.age+=years
    }
    func changeId(to newId: String){
        self.uniqueId = newId
    }
}

extension Person{
    func printInfo(){
        var info = """
            Name: \(self.name)
            Age: \(self.age)
            Id: \(self.uniqueId)
            """
        print(info)
    }
}
@main
struct SwiftProject{
    static let invalidInputMessage = "Invalid input"
    static func validateString(inputMessage: String) -> String{
        
        while true{
            print(inputMessage,terminator: "")
            guard let input = readLine(), input.count >= 2 else{
                print(invalidInputMessage)
                continue
            }
            return input
        }
    }
    static func validateUnsigned(inputMessage: String) -> UInt{
        while true{
            print(inputMessage,terminator: "")
            guard let input = UInt(readLine() ?? "") else{
                print(invalidInputMessage)
                continue
            }
            return input
        }
    }
    static func main(){
        var name = validateString(inputMessage: "Enter name: ")
        var age = validateUnsigned(inputMessage: "Enter age: ")
        var id = "id../"
        for i in 1...50 where i % 4 == 0 {
            id += String(i)
        }
        var person = Person(name: name,age:age,uniqueId: id)
        person.printInfo();
    }
}
