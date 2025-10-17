// TASK 1
for i in 1...100 {
    if i % 3 == 0 && i % 5 == 0 {
        print("FizzBuzz \(i)")
    } else if i % 3 == 0 {
        print("Fizz \(i)")
    } else if i % 5 == 0 {
        print("Buzz \(i)")
    }
}

// TASK 2
func isPrime(_ n: Int) -> Bool {
    if n < 2 { return false }
    for i in 2..<n {
        if n % i == 0 { return false }
    }
    return true
}
print(isPrime(13))

// TASK 3
func cToF(_ c: Double) -> Double { (c * 9/5) + 32 }
func cToK(_ c: Double) -> Double { c + 273.15 }
func fToC(_ f: Double) -> Double { (f - 32) * 5/9 }
func fToK(_ f: Double) -> Double { (f - 32) * 5/9 + 273.15 }
func kToC(_ k: Double) -> Double { k - 273.15 }
func kToF(_ k: Double) -> Double { (k - 273.15) * 9/5 + 32 }

print("Введите число:")
if let s = readLine(), let value = Double(s) {
    print("Введите единицу (C, F или K):")
    if let unit = readLine() {
        if unit == "C" {
            print("F: \(cToF(value))")
            print("K: \(cToK(value))")
        } else if unit == "F" {
            print("C: \(fToC(value))")
            print("K: \(fToK(value))")
        } else if unit == "K" {
            print("C: \(kToC(value))")
            print("F: \(kToF(value))")
        } else {
            print("Неверная единица")
        }
    }
}


// TASK 4
var shoppingList: [String] = []

while true {
    print("""
    
    1. Add item
    2. Remove item
    3. Show list
    4. Exit
    Enter choice:
    """)
    
    if let choice = readLine() {
        if choice == "1" {
            print("Enter item to add:")
            if let item = readLine() {
                shoppingList.append(item)
                print("\(item) added!")
            }
        } else if choice == "2" {
            print("Enter item to remove:")
            if let item = readLine() {
                if let index = shoppingList.firstIndex(of: item) {
                    shoppingList.remove(at: index)
                    print("\(item) removed!")
                } else {
                    print("Item not found!")
                }
            }
        } else if choice == "3" {
            print("Shopping list:")
            if shoppingList.isEmpty {
                print("List is empty.")
            } else {
                for (i, item) in shoppingList.enumerated() {
                    print("\(i + 1). \(item)")
                }
            }
        } else if choice == "4" {
            print("Goodbye!")
            break
        } else {
            print("Invalid choice, try again.")
        }
    }
}


// TASK 5
import Foundation

print("Enter a sentence:")

if let text = readLine() {
    let cleanText = text.lowercased().components(separatedBy: CharacterSet.punctuationCharacters).joined()
    let words = cleanText.split(separator: " ").map { String($0) }
    var freq: [String: Int] = [:]
    
    for word in words {
        freq[word, default: 0] += 1
    }
    
    print("\nWord frequencies:")
    for (word, count) in freq {
        print("\(word): \(count)")
    }
}


// TASK 6
func fibonacci(_ n: Int) -> [Int] {
    if n <= 0 { return [] }
    if n == 1 { return [0] }
    var res = [0, 1]
    for _ in 2..<n { res.append(res[res.count - 1] + res[res.count - 2]) }
    return res
}
print(fibonacci(10))

// TASK 7
let students = ["A": 85, "B": 92, "C": 78]
let scores = Array(students.values)
let avg = scores.reduce(0, +) / scores.count
let maxS = scores.max() ?? 0
let minS = scores.min() ?? 0
print("Avg: \(avg), Max: \(maxS), Min: \(minS)")
for (name, score) in students {
    if score >= avg { print("\(name): \(score) (Above avg)") }
    else { print("\(name): \(score) (Below avg)") }
}

// TASK 8
func isPalindrome(_ text: String) -> Bool {
    var cleaned = ""
    for ch in text.lowercased() {
        if ch.isLetter || ch.isNumber {
            cleaned.append(ch)
        }
    }
    let reversed = String(cleaned.reversed())
    return cleaned == reversed
}

print(isPalindrome("Racecar"))   
print(isPalindrome("Hello"))    
)

// TASK 9
while true {
    print("Enter first number:")
    guard let n1 = Int(readLine() ?? "") else { continue }
    print("Enter second number:")
    guard let n2 = Int(readLine() ?? "") else { continue }
    print("Enter operation (+, -, *, /):")
    let op = readLine() ?? ""
    var res = 0
    if op == "+" { res = n1 + n2 }
    else if op == "-" { res = n1 - n2 }
    else if op == "*" { res = n1 * n2 }
    else if op == "/" {
        if n2 == 0 {
            print("Error: divide by zero")
            continue
        } else { res = n1 / n2 }
    } else {
        print("Wrong op")
        continue
    }
    print("Result: \(res)")
    print("Type Stop to exit:")
    if readLine() == "Stop" { break }
}

// TASK 10
func hasUniqueChars(_ text: String) -> Bool {
    var set: Set<Character> = []
    for c in text {
        if set.contains(c) { return false }
        set.insert(c)
    }
    return true
}
print(hasUniqueChars("Swift"))

