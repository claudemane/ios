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
func cToF(_ c: Double) -> Double { (c * 9 / 5) + 32 }
func cToK(_ c: Double) -> Double { c + 273.15 }
func fToC(_ f: Double) -> Double { (f - 32) * 5 / 9 }
func fToK(_ f: Double) -> Double { (f - 32) * 5 / 9 + 273.15 }
func kToC(_ k: Double) -> Double { k - 273.15 }
func kToF(_ k: Double) -> Double { (k - 273.15) * 9 / 5 + 32 }

print(cToF(25))
print(fToC(77))
print(kToC(300))

// TASK 4
var list: [String] = []
list.append("Milk")
list.append("Bread")
print(list)
list.remove(at: 0)
print(list)

// TASK 5
let text = "Hello hello world world world"
let clean = text.lowercased().filter { $0.isLetter || $0.isWhitespace }
let words = clean.split(separator: " ")
var freq: [String: Int] = [:]
for w in words { freq[String(w), default: 0] += 1 }
for (word, count) in freq { print("\(word): \(count)") }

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
    let clean = text.lowercased().filter { $0.isLetter }
    return clean == String(clean.reversed())
}
print(isPalindrome("Kazak"))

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
