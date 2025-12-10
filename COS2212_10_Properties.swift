/*
  /* COS2212 | 30 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Properties */
*/

/* ---------------------------------------------------------------------------- */
import Foundation

// * Stored Properties * //
print("\n \n---------- Stored Properties ---------- \n ")

struct Number {
  var string = ""
  var int = 0
}

var one = Number(string: "one", int: 1)
print(one) // ? Output: Number(string: "one", int: 1)

one.string = "หนึ่ง"
print(one) // ? Output: Number(string: "หนึ่ง", int: 1)

/* ---------------------------------------------------------------------------- */

// * Stored Properties of Constant Structure Instances * //
print("\n \n---------- Stored Properties of Constant Structure Instances ---------- \n ")

let two = Number(string: "two", int: 2)
print(two) // ? Output: Number(string: "two", int: 2)

// two.string = "สอง" // ! error: cannot assign to property: 'two' is a 'let' constant

/* ---------------------------------------------------------------------------- */

// * Lazy Stored Properties * //
print("\n \n---------- Lazy Stored Properties ---------- \n ")

struct Add {
  lazy var sum = Number()
  var x: Number
  var y: Number

  mutating func add() {
    sum.int = x.int + y.int
  }
}

var oneAddTwo = Add(x: one, y: two)
print(oneAddTwo) // ? Output: Add($__lazy_storage_$_sum: nil, x: main.Number(string: "หนึ่ง", int: 1), y: main.Number(string: "two", int: 2))
print(type(of: oneAddTwo.sum)) // ? Output: Number

oneAddTwo.add()
print(oneAddTwo) // ? Output: Add($__lazy_storage_$_sum: Optional(main.Number(string: "", int: 3)), x: main.Number(string: "หนึ่ง", int: 1), y: main.Number(string: "two", int: 2
print(oneAddTwo.x.int) // ? Output: 1
print(oneAddTwo.y.int) // ? Output: 2
print(oneAddTwo.sum.int) // ? Output: 3
print(type(of: oneAddTwo.sum)) // ? Output: Number

/* ---------------------------------------------------------------------------- */

// * Computed Properties * //
print("\n \n---------- Computed Properties ---------- \n ")

struct Circle {
  var radius: Double
  var area: Double {
    get {
      return Double.pi * (radius * radius)
    }
    set(newArea) {
      radius = sqrt(newArea / Double.pi)
    }
  }
}

var myCircle = Circle(radius: 6)
print(myCircle.radius) // ? Output: 6.0
print(myCircle.area) // ? Output: 113.09733552923255

myCircle.area = 12
print(myCircle.radius) // ? Output: 1.9544100476116797
print(myCircle.area) // ? Output: 12.0

/* ---------------------------------------------------------------------------- */

// * Shorthand Setter Declaration * //
print("\n \n---------- Shorthand Setter Declaration ---------- \n ")

struct CircleWithShorthandSetter {
  var radius: Double
  var area: Double {
    get {
      return Double.pi * (radius * radius)
    }
    set {
      radius = sqrt(newValue / Double.pi)
    }
  }
}

var myCircleWithShorthandSetter = CircleWithShorthandSetter(radius: 1.9544100476116797)
print(myCircleWithShorthandSetter.radius) // ? Output: 1.9544100476116797
print(myCircleWithShorthandSetter.area) // ? Output: 12.0

myCircleWithShorthandSetter.area = 113.09733552923255
print(myCircleWithShorthandSetter.radius) // ? Output: 6.0
print(myCircleWithShorthandSetter.area) // ? Output: 113.09733552923255

/* ---------------------------------------------------------------------------- */

// * Shorthand Getter Declaration * //
print("\n \n---------- Shorthand Getter Declaration ---------- \n ")

struct CircleWithShorthandGetter {
  var radius: Double
  var area: Double {
    get { 
      Double.pi * (radius * radius)
    }
    set {
      radius = sqrt(newValue / Double.pi)
    }
  }
}

var myCircleWithShorthandGetter = CircleWithShorthandGetter(radius: 3)
print(myCircleWithShorthandGetter.radius) // ? Output: 3.0
print(myCircleWithShorthandGetter.area) // ? Output: 28.274333882308138

myCircleWithShorthandGetter.area = 12.5
print(myCircleWithShorthandGetter.radius) // ? Output: 1.9947114020071635
print(myCircleWithShorthandGetter.area) // ? Output: 12.5

/* ---------------------------------------------------------------------------- */

// * Read-Only Computed Properties * //
print("\n \n---------- Read-Only Computed Properties ---------- \n ")

struct CircleReadOnly {
  var radius: Double
  var area: Double {
    Double.pi * (radius * radius)
  }
}

var myCircleReadOnly = CircleReadOnly(radius: 7.3)
print(myCircleReadOnly.radius) // ? Output: 7.3
print(myCircleReadOnly.area) // ? Output: 167.41547250980008

// myCircleReadOnly.area = 5 // ! error: cannot assign to property: 'area' is a get-only property

/* ---------------------------------------------------------------------------- */

// * Property Observers * //
print("\n \n---------- Property Observers ---------- \n ")

class Password {
  var password = "" {
    willSet {
      print("รหัสผ่านใหม่คือ \(newValue)")
    }
    didSet {
      print("รหัสผ่านเดิมคือ \(oldValue)")
    }
  }
}

let myPassword = Password()

myPassword.password = "Admin1234"
/* 
  ? Output:
  รหัสผ่านใหม่คือ Admin1234
  รหัสผ่านเดิมคือ 
*/
print(myPassword.password) // ? Output: Admin1234

myPassword.password = "1234Admin"
/* 
  ? Output:
  รหัสผ่านใหม่คือ 1234Admin
  รหัสผ่านเดิมคือ Admin1234
*/
print(myPassword.password) // ? Output: 1234Admin

/* ---------------------------------------------------------------------------- */

// * Property Wrappers * //
print("\n \n---------- Property Wrappers ---------- \n ")

@propertyWrapper
struct HexNumber {
  private var number = ""
  var wrappedValue: String {
    get { return number }
    set {
      let hexDigit = "0123456789abcdefABCDEF"
      var validHex = true

      for num in newValue {
        if !hexDigit.contains(num) {
          validHex = false
          break
        }
      }
      
      if newValue.count <= 2 && validHex {
        number = newValue
      } else {
        number = "FF" 
        print("ค่าต้องไม่เกิน 255")
      }
    }
  }
}

struct ColorHex {
  @HexNumber var r: String
  @HexNumber var g: String
  @HexNumber var b: String

  func printColor() {
    print("#\(r)\(g)\(b)") 
  }
}

var myColorHex = ColorHex()
myColorHex.printColor() // ? Output: #

myColorHex.r = "FF"
myColorHex.g = "00"
myColorHex.b = "00"
myColorHex.printColor() // ? Output: #FF0000

myColorHex.g = "FFF" // ? Output: ค่าต้องไม่เกิน 255
myColorHex.printColor() // ? Output: #FFFF00

myColorHex.g = "G" // ? Output: ค่าต้องไม่เกิน 255
myColorHex.printColor() // ? Output: #FFFFFF

/* ---------------------------------------------------------------------------- */

// * Setting Initial Values for Wrapped Properties * //
print("\n \n---------- Setting Initial Values for Wrapped Properties ---------- \n ")

@propertyWrapper
struct HexNumberWithLength {
  private var number = ""
  private var length: Int

  var wrappedValue: String {
    get { return number }
    set { validHex(value: newValue) }
  }

  init() {
    length = 2
    number = "00"
  }

  init(length: Int) {
    self.length = length
    number = "00"
  }

  init(wrappedValue: String) {
    length = 2
    validHex(value: wrappedValue)
  }

  init(wrappedValue: String, length: Int) {
    self.length = length
    validHex(value: wrappedValue)
  }

  mutating func validHex(value: String)  {
    let hexDigit = "0123456789abcdefABCDEF"
    var validHex = true

    for num in value {
      if !hexDigit.contains(num) {
        validHex = false
        break
      }
    }

    if value.count <= length && validHex {
      number = value
    } else {
      print("ค่าไม่ถูกต้อง")
    }
  }
}

struct ColorHexRGB {
  @HexNumberWithLength var r: String
  @HexNumberWithLength var g: String
  @HexNumberWithLength var b: String

  func printColor() {
    print("#\(r)\(g)\(b)") 
  }
}

var myColorHexRGB = ColorHexRGB()
myColorHexRGB.printColor() // ? Output: #000000

myColorHexRGB.r = "G" // ? Output: ค่าไม่ถูกต้อง
myColorHexRGB.printColor() // ? Output: #000000
print("\n ")


struct ColorHexRGBWithDefaultValue {
  @HexNumberWithLength var r = "FF"
  @HexNumberWithLength var g = "FF"
  @HexNumberWithLength var b = "FF"

  func printColor() {
    print("#\(r)\(g)\(b)") 
  }
}

var myColorHexRGBWithDefaultValue = ColorHexRGBWithDefaultValue()
myColorHexRGBWithDefaultValue.printColor() // ? Output: #FFFFFF

myColorHexRGBWithDefaultValue.b = "z" // ? Output: ค่าไม่ถูกต้อง
myColorHexRGBWithDefaultValue.printColor() // ? Output: #FFFFFF
print("\n ")


struct ColorHexRGBWithDefaultValueAndLength {
  @HexNumberWithLength(wrappedValue: "00", length: 2) var r: String
  @HexNumberWithLength(wrappedValue: "00", length: 2) var g: String
  @HexNumberWithLength(wrappedValue: "00", length: 2) var b: String
  
  func printColor() {
    print("#\(r)\(g)\(b)") 
  }
}

var myColorHexRGBWithDefaultValueAndLength = ColorHexRGBWithDefaultValueAndLength()
myColorHexRGBWithDefaultValueAndLength.printColor() // ? Output: #000000

myColorHexRGBWithDefaultValueAndLength.g = "Ff"
myColorHexRGBWithDefaultValueAndLength.printColor() // ? Output: #00Ff00
print("\n ")


struct Color {
  @HexNumberWithLength(length: 6) var hex = "000080"
}

var myColor = Color()
print("#\(myColor.hex)") // ? Output: #000080

myColor.hex = "FF0"
print("#\(myColor.hex)") // ? Output: #FF0

myColor.hex = "FFG" // ? Output: ค่าไม่ถูกต้อง
print("#\(myColor.hex)") // ? Output: #FF0

myColor.hex = "FFFFFFF" // ? Output: ค่าไม่ถูกต้อง
print("#\(myColor.hex)") // ? Output: #FF0

/* ---------------------------------------------------------------------------- */

// * Projecting a Value From a Property Wrapper * //
print("\n \n---------- Projecting a Value From a Property Wrapper ---------- \n ")

@propertyWrapper
class HexNumberWithProjectedValue {
  private var number = ""
  private(set) var projectedValue = ("", false)

  var wrappedValue: String {
    get { return number }
    set { validHex(value: newValue) }
  }

  init() {
    number = "00"
    projectedValue.0 = "ตั้งค่าเริ่มต้นเป็น 00"
    projectedValue.1 = false
  }

  init(wrappedValue: String) {
    validHex(value: wrappedValue)
  }

  func validHex(value: String)  {
    let hexDigit = "0123456789abcdefABCDEF"
    var validHex = true

    if value.count > 2 {
      projectedValue.0 = "ไม่มีการเปลี่ยนแปลงค่า เนื่องจากความยาวเกิน 2 หลัก"
      projectedValue.1 = true
    } else {
      for num in value {
        if !hexDigit.contains(num) {
          validHex = false
          break
        }
      }

      if value.count <= 2 && validHex {
        projectedValue.0 = "เปลี่ยนแปลงค่าจาก \(number) เป็น \(value) แล้ว"
        projectedValue.1 = false
        number = value
      } else {
        projectedValue.0 = "ไม่มีการเปลี่ยนแปลงค่า เนื่องจากค่าไม่ถูกต้อง"
        projectedValue.1 = true
      }
    }
  }
}

struct ColorWithProjectedValue {
  @HexNumberWithProjectedValue var r: String
  @HexNumberWithProjectedValue var g: String
  @HexNumberWithProjectedValue var b: String

  init() {}
  init(r: String, g: String, b: String) {
    self.r = r
    self.g = g
    self.b = b
  }
  
  func printColor() {
    print("#\(r)\(g)\(b)") 
  }
}

var myColorWithProjected = ColorWithProjectedValue()
print(myColorWithProjected.$r) // ? Output: ("ตั้งค่าเริ่มต้นเป็น 00", false)
print(myColorWithProjected.$g) // ? Output: ("ตั้งค่าเริ่มต้นเป็น 00", false)
print(myColorWithProjected.$b) // ? Output: ("ตั้งค่าเริ่มต้นเป็น 00", false)
myColorWithProjected.printColor() // ? Output: #000000
print("\n ")

myColorWithProjected.r = "FF0"
myColorWithProjected.g = "FG"
myColorWithProjected.b = "FF"

print(myColorWithProjected.$r) // ? Output: ("ไม่มีการเปลี่ยนแปลงค่า เนื่องจากความยาวเกิน 2 หลัก", true)
print(myColorWithProjected.$g) // ? Output: ("ไม่มีการเปลี่ยนแปลงค่า เนื่องจากค่าไม่ถูกต้อง", true)
print(myColorWithProjected.$b) // ? Output: ("เปลี่ยนแปลงค่าจาก 00 เป็น FF แล้ว", false)
myColorWithProjected.printColor() // ? Output: #0000FF
print("\n ")

myColorWithProjected = ColorWithProjectedValue(r: "FG", g: "FF", b: "FF0")
print(myColorWithProjected.$r) // ? Output: ("ไม่มีการเปลี่ยนแปลงค่า เนื่องจากค่าไม่ถูกต้อง", true)
print(myColorWithProjected.$g) // ? Output: ("เปลี่ยนแปลงค่าจาก 00 เป็น FF แล้ว", false)
print(myColorWithProjected.$b) // ? Output: ("ไม่มีการเปลี่ยนแปลงค่า เนื่องจากความยาวเกิน 2 หล
myColorWithProjected.printColor() // ? Output: #00FF00

/* ---------------------------------------------------------------------------- */

// * Global and Local Variables * //
print("\n \n---------- Global and Local Variables ---------- \n ")

func hexToDec(_ number: String) -> Int? {
  @HexNumberWithProjectedValue var hex = number;

  if !$hex.1 {

    let hexDigits = Array(hex.reversed())
    var int = 0;
    
    for (index, char) in hexDigits.enumerated() {
      let value: Int
      
      switch char {
        case "A", "a": value = 10
        case "B", "b": value = 11
        case "C", "c": value = 12
        case "D", "d": value = 13
        case "E", "e": value = 14
        case "F", "f": value = 15
        default: value = Int(String(char))!
      }
      
      int += value * Int(pow(Double(16), Double(index)))
    }

    return int
  }

  return nil;
}

if let number = hexToDec("F5") { // ? Output: 245
  print(number)
}

if let number = hexToDec("gg") { // ? Output: 
  print(number)
}

if let number = hexToDec("FFF") { // ? Output: 
  print(number)
}

@propertyWrapper
struct HexNumberWithLength {
  private var number = ""
  private var length: Int

  var wrappedValue: String {
    get { return number }
    set { validHex(value: newValue) }
  }

  init() {
    length = 2
    number = "00"
  }

  init(length: Int) {
    self.length = length
    number = "00"
  }

  init(wrappedValue: String) {
    length = 2
    validHex(value: wrappedValue)
  }

  init(wrappedValue: String, length: Int) {
    self.length = length
    validHex(value: wrappedValue)
  }

  mutating func validHex(value: String)  {
    let hexDigit = "0123456789abcdefABCDEF"
    var validHex = true

    for num in value {
      if !hexDigit.contains(num) {
        validHex = false
        break
      }
    }

    if value.count <= length && validHex {
      number = value
    } else {
      print("ค่าไม่ถูกต้อง")
    }
  }
}

// @HexNumberWithLength var blackHex = "#000000" // ! error: property wrappers are not yet supported in top-level code

// struct ColorWithComputed  {
//   var r: String
//   var g: String
//   var b: String

//   @HexNumberWithLength(length: 6) var code: String { // ! error: property wrapper cannot be applied to a computed property
//     return r + g + b
//   }
// }

// struct ColorWithObservers  {
//   @HexNumberWithLength(length: 6) var code: String {
//     willSet {
//       print("สีใหม่คือ \(newValue)")
//     }
//     didSet {
//       print("สีเดิมคือ \(oldValue)")
//     }
//   }
// }

// var blueColor = ColorWithObservers(code: "0000FF") // ! error: cannot convert value of type 'String' to expected argument type 'HexNumberWithLength'

struct ColorWithObservers  {
  @HexNumberWithLength(length: 6) var code = "000" {
    willSet {
      print("สีใหม่คือ \(newValue)")
    }
    didSet {
      print("สีเดิมคือ \(oldValue)")
    }
  }
}

var blueColor = ColorWithObservers(code: "0000FF")
print(blueColor.code) // ? Output: 0000FF

blueColor.code = "000080" // ? Output: สีใหม่คือ 000080 สีเดิมคือ 0000FF
print(blueColor.code) // ? Output: 000080

/* ---------------------------------------------------------------------------- */

// * Type Property Syntax * //
print("\n \n---------- Type Property Syntax ---------- \n ")

enum Days {
  static var name = "sun"
}

class Month {
  static var name = "jan"
}

struct Order {
  static var waitingCount = 0;
  var menu: String

  init() {
    menu = ""
    Order.waitingCount += 1
  }

  init(_ menu: String) {
    self.menu = menu
    Order.waitingCount += 1
  }

  mutating func successOrder() {
    menu = ""
    print("Order success")
    Order.waitingCount -= 1
  }
}

/* ---------------------------------------------------------------------------- */

// * Querying and Setting Type Properties * //
print("\n \n---------- Querying and Setting Type Properties ---------- \n ")

print(Days.name) // ? Output: sun
print(Month.name) // ? Output: jan
print(Order.waitingCount) // ? Output: 0
print("\n ")

Days.name = "mon"
Month.name = "aug"
Order.waitingCount = 10;

print(Days.name) // ? Output: mon
print(Month.name) // ? Output: aug
print(Order.waitingCount) // ? Output: 10
print("\n ")

var pizza = Order("Pizza")
print(Order.waitingCount) // ? Output: 11

var spaghetti = Order()
print(Order.waitingCount) // ? Output: 12

spaghetti.menu = "Spaghetti"

spaghetti.successOrder() // ? Output: Order success
print(Order.waitingCount) // ? Output: 11

pizza.successOrder() // ? Output: Order success
print(Order.waitingCount) // ? Output: 10

/* ---------------------------------------------------------------------------- */