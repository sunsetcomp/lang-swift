import Foundation

let VERSION = "1.0.0"
let NAME = "lang-swift"

func fib(_ n: Int) -> [Int] {
    let count = max(0, min(n, 50))
    var out: [Int] = []
    out.reserveCapacity(count)
    var a = 0
    var b = 1
    for _ in 0..<count {
        out.append(a)
        let next = a + b
        a = b
        b = next
    }
    return out
}

func primes(_ rawLimit: Int) -> [Int] {
    let limit = max(2, min(rawLimit, 200))
    var sieve = [Bool](repeating: true, count: limit + 1)
    sieve[0] = false
    sieve[1] = false
    var p = 2
    while p * p <= limit {
        if sieve[p] {
            var m = p * p
            while m <= limit {
                sieve[m] = false
                m += p
            }
        }
        p += 1
    }
    return (2...limit).filter { sieve[$0] }
}

func parseIntOr(_ value: String, _ fallback: Int) -> Int {
    return Int(value) ?? fallback
}

func usage() -> String {
    return [
        "Sunset Polyglot - Swift CLI v\(VERSION)",
        "Usage: swift main.swift <command> [arg]",
        "Commands:",
        "  hello [name]    Greet someone",
        "  fib [n]         First n Fibonacci numbers (default 10)",
        "  primes [limit]  Primes up to limit (default 30)",
        "  version         Show CLI version",
    ].joined(separator: "\n")
}

let args = CommandLine.arguments
let cmd = args.count > 1 ? args[1] : "help"
let arg = args.count > 2 ? args[2] : ""

switch cmd {
case "hello":
    print("Hello, \(arg.isEmpty ? "world" : arg)! Welcome to Swift x Sunset Polyglot.")
case "fib":
    print(fib(parseIntOr(arg, 10)).map(String.init).joined(separator: " "))
case "primes":
    print(primes(parseIntOr(arg, 30)).map(String.init).joined(separator: " "))
case "version":
    print("\(NAME) v\(VERSION) - sunsetcomp")
default:
    print(usage())
}
