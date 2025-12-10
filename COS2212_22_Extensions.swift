/*
  * COS2212 | Extensions
  * 6505000270 ศุภณัฐ แซ่เตีย
*/

/* ---------------------------------------------------------------------------- */

// * Computed Properties * //

extension Int {
  var binary: String { String(self, radix: 2) }
  var octal: String { String(self, radix: 8) }
  // var hexadecimal: String { String(self, radix: 16) } // ! error: 'let' declarations cannot be computed properties
  var hexadecimal: String { String(self, radix: 16) } 
  var powerTwo: Int { return self * self }
}

var decimal = 12
print(decimal.binary) // ? Output: 1100
print(decimal.octal) // ? Output: 14
print(decimal.hexadecimal) // ? Output: c
print(decimal.powerTwo) // ? Output: 144
print(decimal.binary + binary.octal + decimal.hexadecimal) // ? Output: 110014c
print(2.powerTwo + 4.powerTwo) // ? Output: 20

/* ---------------------------------------------------------------------------- */

// * Initializers * //

struct Parson {
  var firstName: String
  var lastName: String
}

var johnDoe = Parson(firstName: "John", lastName: "Doe")
print("\(johnDoe.firstName) \(johnDoe.lastName)") // ? Output: John Doe

extension Parson {
  init(_ parson: Parson) {
    self = parson
  }
}

var parson = Parson(firstName: "Emma", lastName: "Johnson")
print("\(parson.firstName) \(parson.lastName)") // ? Output: Emma Johnson

parson = Parson(johnDoe)
print("\(parson.firstName) \(parson.lastName)") // ? Output: John Doe

/* ---------------------------------------------------------------------------- */

// * Methods * //

extension Parson {
  func getFullName() -> String { "\(firstName) \(lastName)" }
}

print(parson.getFullName()) // ? Output: John Doe

/* ---------------------------------------------------------------------------- */

// * Mutating Instance Methods * //

extension Int {
  mutating func newValue(by: (Int) -> Int) {  
    self = by(self)
  }
}

print(decimal) // ? Output: 12
decimal.newValue() { oldValue in oldValue * 10 }
print(decimal) // ? Output: 120

let one = 1
print(one.binary) // ? Output: 1

one.newValue() { oldValue in oldValue * 10 } // ! error: cannot use mutating member on immutable value: 'one' is a 'let'

/* ---------------------------------------------------------------------------- */

// * Subscripts * //

extension Parson {
  subscript(index: Int) -> String {
    return switch index {
      case 0: firstName
      case 1: lastName
      default: "ไม่พบข้อมูล"
    }
  }
}

print(johnDoe[0]) // ? Output: John
print(johnDoe[1]) // ? Output: Doe
print(johnDoe[2]) // ? Output: ไม่พบข้อมูล

/* ---------------------------------------------------------------------------- */

// * Nested Types * //





/* ---------------------------------------------------------------------------- */