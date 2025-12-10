/*
  /* COS2212 | 13 Aug 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Initialization */
*/

/* ---------------------------------------------------------------------------- */

// * Initializers * //

struct Hello {
  var text: String
  
  init() { text = "Hello" }
}

let en = Hello();
print(en.text) // ? Output: Hello

/* ---------------------------------------------------------------------------- */

// * Default Property Values * //

struct Hello {
  var text = "สวัสดี"
}

let th = Hello();
print(th.text) // ? Output: สวัสดี

/* ---------------------------------------------------------------------------- */

// * Initialization Parameters * //

struct Hello {
  var text: String
  
  init(text: String) { self.text = text }
}

let helloKorea = Hello(text: "안녕하세요")
print(helloKorea.text) // ? Output: 안녕하세요

/* ---------------------------------------------------------------------------- */

// * Parameter Names and Argument Labels * //

struct Hello {
  var text: String
  
  init(isEN: Bool) { 
    text = isEN ?"Hello" : "สวัสดี"
  }

  init(isTH: Bool) { 
    text = isTH ? "สวัสดี" : "Hello"
  }
}

let helloEN = Hello(isEN: true)
let helloNotEN = Hello(isEN: false)
let helloTH = Hello(isTH: true)
let helloNotTH = Hello(isTH: false)

print(helloEN.text) // ? Output: Hello
print(helloNotEN.text) // ? Output: สวัสดี
print(helloTH.text) // ? Output: สวัสดี
print(helloNotTH.text) // ? Output: Hello

/* ---------------------------------------------------------------------------- */

// * Initializer Parameters Without Argument Labels * //

struct Hello {
  var text: String

  init(_ text: String) {
    self.text = text
  }
}

let helloJapan = Hello("こんにちは")
print(helloJapan.text) // ? Output: こんにちは

/* ---------------------------------------------------------------------------- */

// * Optional Property Types * //

class Hello { 
  var text: String?
}

let hello = Hello()
print(hello.text ?? "null") // ? Output: null

hello.text = "Hello"
print(hello.text ?? "null") // ? Output: Hello

hello.text = "Hi"
print(hello.text ?? "null") // ? Output: Hi

/* ---------------------------------------------------------------------------- */

// * Assigning Constant Properties During Initialization * //

class Hello { 
  let text: String

  init() { text = "Hello" }
}

let hello = Hello()
print(hello.text) // ? Output: Hello

hello.text = "Hi" // ! error: cannot assign to property: 'text' is a 'let' constant

/* ---------------------------------------------------------------------------- */

// * Default Initializers * //

class Hello {
  var text = "สวัสดี"
}

let hello = Hello()
print(hello.text) // ? Output: สวัสดี

/* ---------------------------------------------------------------------------- */

// * Memberwise Initializers for Structure Types * //

struct Hello {
  let text: String
}

let helloEN = Hello(text: "Hello")
print(hello.text) // ? Output: Hello

let hello = Hello() // ! error: missing argument for parameter 'text' in call

/* ---------------------------------------------------------------------------- */

// * Initializer Delegation for Value Types * //
struct Color {
  var r = 0
  var g = 0
  var b = 0

  init(r: Int) { self.r = r }
  init(g: Int) { self.g = g }
  init(b: Int) { self.b = b }
  
  init(r: Int, g: Int, b: Int) { 
    self.init(r: r)
    self.init(g: g)
    self.init(b: b)
  }

  func show() {
    print("R: \(r) | G: \(g) | B: \(b)")
  }
}

let red = Color(r: 255)
let green = Color(g: 255)
let blue = Color(b: 255)
let cyan = Color(r: 1, g: 255, b: 255)

red.show() // ? Output: R: 255 | G: 0 | B: 0
green.show() // ? Output: R: 0 | G: 255 | B: 0
blue.show() // ? Output: R: 0 | G: 0 | B: 255
cyan.show() // ? Output: R: 0 | G: 0 | B: 255

/* ---------------------------------------------------------------------------- */

// * Initializer Inheritance and Overriding * //

class Food {
  var category: String
  
  init(category: String) {
    print("new Food") 
    self.category = category
    print(self.category) 
  }
}

class Yentafo: Food {
  var noodles: String

  override init(category: String) {
    print("new Yentafo") 
    noodles = ""
    super.init(category: category)
    print(noodles) 
  }

  init(category: String, noodles: String) {
    print("new Yentafo") 
    self.noodles = noodles
    super.init(category: category)
    print(self.noodles) 
  }
}

let myFood = Food(category: "น้ำดื่ม")
/*
  ? Output: 
  new Food
  น้ำดืม
*/

let เล็กโฟ = Yentafo(category: "ก๋วยเตี๋ยว", noodles: "เล็ก")
/*
  ? Output: 
  new Yentafo
  new Food
  ก๋วยเตี๋ยว
  เล็ก
*/

let เย็นตาโฟ = Yentafo(category: "ก๋วยเตี๋ยว")
/*
  ? Output: 
  new Yentafo
  new Food
  ก๋วยเตี๋ยว
  
*/

/* ---------------------------------------------------------------------------- */

// * Designated and Convenience Initializers in Action * //

class Food {
  var category: String

  init(category: String) {
    print("new Food") 
    self.category = category
    print(self.category) 
  }

  convenience init() {
    print("new Food convenience")
    category = "food" // ! error: 'self' used before 'self.init' call or assignment to 'self'
  } // ! error: 'self.init' isn't called on all paths before returning from initializer
}

class Food {
  var category: String

  init(category: String) {
    print("new Food") 
    self.category = category
    print(self.category) 
  }

  convenience init() {
    print("new Food convenience")
    self.init(category: "food")
  }
}

class Yentafo: Food {
  var noodles: String

  convenience init() {
    print("new Yentafo convenience")
    self.init(category: "ก๋วยเตี๋ยว", noodles: "")
  }

  override init(category: String) {
    print("new Yentafo") 
    noodles = ""
    super.init(category: category)
    print(noodles) 
  }

  init(category: String, noodles: String) {
    print("new Yentafo") 
    self.noodles = noodles
    super.init(category: category)
    print(self.noodles) 
  }
}

let food = Food();
/*
  ? Output: 
  new Food convenience
  new Food
  food
*/

let yentafo = Yentafo();
/*
  ? Output: 
  new Yentafo convenience
  new Yentafo
  new Food
  ก๋วยเตี๋ยว

*/

// ============================================================================ */

class Food {
  var category: String

  init(category: String) {
    self.category = category
  }

  convenience init() {
    self.init(category: "food") 
  }

  convenience init(isNoodles: Bool) {
    if isNoodles { 
      self.init(category: "noodles")
    } else {
      self.init(category: "food")
    }
  }
}

class Yentafo: Food {
  var noodles: String

  // override convenience init() { // ! error: initializer does not override a designated initializer from its superclass
  //   noodles = "เส้นหมี่"
  //   self.init(isNoodles: true)!
  // }

  // override init() { // ! error: initializer does not override a designated initializer from its superclass
  //   noodles = "เส้นหมี่"
  //   self.init(isNoodles: true)!
  // }

  // init() {
  //   noodles = "เส้นหมี่"
  //   super.init(isNoodles: true) // ! error: must call a designated initializer of the superclass 'Food'
  // }

  init() {
    noodles = "เส้นหมี่"
    super.init(category: "ก๋วยเตี๋ยว")
  }

  override init(category: String) {
    noodles = "เส้นหมี่"
    super.init(category: category)
  }

  init(noodles: String) {
    self.noodles = noodles
    super.init(category: "ก๋วยเตี๋ยว")
  }
}

var food = Food(); print(food.category) // ? Output: food
food = Food(category: "อาหารจีน"); print(food.category) // ? Output: อาหารจีน
food = Food(isNoodles: false); print(food.category) // ? Output: food
food = Food(isNoodles: true); print(food.category) // ? Output: noodles

var yentafo = Yentafo(); print("\(yentafo.category), \(yentafo.noodles)") // ? Output: ก๋วยเตี๋ยว, เส้นหมี่
yentafo = Yentafo(category: "noodles"); print("\(yentafo.category), \(yentafo.noodles)") // ? Output: noodles, เส้นหมี่
yentafo = Yentafo(noodles: "เส้นใหญ่"); print("\(yentafo.category), \(yentafo.noodles)") // ? Output: ก๋วยเตี๋ยว, เส้นใหญ่

/* ---------------------------------------------------------------------------- */

// * Failable Initializers * //

class Color {
  var r = 0
  var g = 0
  var b = 0
  
  init?(r: Int, g: Int, b: Int) { 
    if r < 0 || r > 255 || g < 0 || g > 255 || b < 0 || b > 255 { return nil }

    self.r = r
    self.g = g
    self.b = b
  }

  func show() {
    print("R: \(r) | G: \(g) | B: \(b)")
  }
}

let cyan = Color(r: 1, g: 255, b: 255)

if let color = cyan { // ? Output: R: 1 | G: 255 | B: 255 
  color.show()
} else {
  print("ค่าสีไม่ถูกต้อง")
}

if let color = Color(r: -1, g: 255, b: 255) { // ? Output: ค่าสีไม่ถูกต้อง 
  color.show()
} else {
  print("ค่าสีไม่ถูกต้อง")
}

print(type(of: cyan)) // ? Output: Optional<Color>

/* ---------------------------------------------------------------------------- */

// * Failable Initializers for Enumerations * //

enum Days {
  case sun, mon, tue, wed, thu, fir, sat

  init?(_ numOfDay: Int) {
    switch numOfDay {
      case 0: self = .sun
      case 1: self = .mon
      case 2: self = .tue
      case 3: self = .wed
      case 4: self = .thu
      case 5: self = .fir
      case 6: self = .sat
      default: return nil
    }
  }
}

let days = [
  Days(0),
  Days(1),
  Days(2),
  Days(3),
  Days(4),
  Days(5),
  Days(6),
  Days(7)
]

for day in days {
  if let day = day {
    print(day) 
  } else {
    print("ไม่พบวันที่") 
  }
}

/*
  ? Output: 
  sun
  mon
  tue
  wed
  thu
  fir
  sat
  ไม่พบวันที่
*/

/* ---------------------------------------------------------------------------- */

// * Failable Initializers for Enumerations with Raw Values * //

enum Days: Int {
  case sun = 0, mon = 1, tue = 2, wed = 3, thu = 4, fir = 5, sat = 6
}

let days = [
  Days(rawValue: 0),
  Days(rawValue: 1),
  Days(rawValue: 2),
  Days(rawValue: 3),
  Days(rawValue: 4),
  Days(rawValue: 5),
  Days(rawValue: 6),
  Days(rawValue: 7)
]

for day in days {
  if let day = day {
    print("\(day.rawValue): \(day)") 
  } else {
    print("ไม่พบวันที่") 
  }
}

/*
  ? Output: 
  0: sun
  1: mon
  2: tue
  3: wed
  4: thu
  5: fir
  6: sat
  ไม่พบวันที่
*/

/* ---------------------------------------------------------------------------- */

// * Propagation of Initialization Failure * //

class Food {
  var category: String
  
  init?(category: String) {
    if category.isEmpty { return nil }

    self.category = category
  }
}

class Yentafo: Food {
  var noodles: String

  init(category: String, noodles: String) {
    self.noodles = noodles
    super.init(category: category) // ! error: a non-failable initializer cannot chain to failable initializer 'ini
  }
}

// ============================================================================ */

class Food {
  var category: String
  
  init?(category: String) {
    if category.isEmpty { return nil }

    self.category = category
  }
}

class Yentafo: Food {
  var noodles: String

  init(category: String, noodles: String) {
    self.noodles = noodles
    super.init(category: category)!
  }
}

let ใหญ่โฟ = Yentafo(category: "ก๋วยเตี๋ยว", noodles: "เส้นใหญ่")
print(ใหญ่โฟ.category) // ? Output: ก๋วยเตี๋ยว
print(ใหญ่โฟ.noodles) // ? Output: เส้นใหญ่

let ก๋วยเตี๋ยว = Yentafo(category: "ก๋วยเตี๋ยว", noodles: "")
print(ก๋วยเตี๋ยว.category) // ? Output: ก๋วยเตี๋ยว
print(ก๋วยเตี๋ยว.noodles) // ? Output: 

let เล็กโฟ = Yentafo(category: "", noodles: "เส้นเล็ก") // ! Fatal error: Unexpectedly found nil while unwrapping an Optional value

// ============================================================================ */

class Food {
  var category: String
  
  init(category: String) {
    self.category = category
  }
}

class Yentafo: Food {
  var noodles: String

  init?(category: String, noodles: String) {
    if noodles.isEmpty { return nil }

    self.noodles = noodles
    super.init(category: category) 
  }
}

if let yentafo = Yentafo(category: "ก๋วยเตี๋ยว", noodles: "เส้นใหญ่") {  // ? Output: ก๋วยเตี๋ยว || เส้นใหญ่
  print("\(yentafo.category) || \(yentafo.noodles)")
} else {
  print("ต้องระบุชนิดเส้น")
}

if let yentafo = Yentafo(category: "ก๋วยเตี๋ยว", noodles: "") {  // ? Output: ต้องระบุชนิดเส้น
  print("\(yentafo.category) || \(yentafo.noodles)")
} else {
  print("ต้องระบุชนิดเส้น")
}

// ============================================================================ */

class Food {
  var category: String
  
  init?(category: String) {
    if category.isEmpty { return nil }

    self.category = category
  }
}

class Yentafo: Food {
  var noodles: String

  init?(category: String, noodles: String) {
    if noodles.isEmpty { return nil }

    self.noodles = noodles
    super.init(category: category) 
  }
}

print(type(of: Yentafo(category: "", noodles: "เส้นใหญ่"))) // ? Output: Optional<Yentafo>

if let yentafo = Yentafo(category: "", noodles: "เส้นใหญ่") {  // ? Output: ข้อมูลไม่ครบ
  print("\(yentafo.category) || \(yentafo.noodles)")
} else {
  print("ข้อมูลไม่ครบ")
}

/* ---------------------------------------------------------------------------- */

// * Overriding a Failable Initializer * //

class Food {
  var category: String

  init() {
    category = ""  
  }

  init?(category: String) {
    if category.isEmpty { return nil }
    self.category = category
  }
}

class Yentafo: Food {
  var noodles: String

  override init() {
    noodles = "บะหมี่"
    super.init(category: "ก๋วยเตี๋ยว")!
  }
}

let yentafo = Yentafo()
print(yentafo.category) // ? Output: ก๋วยเตี๋ยว
print(yentafo.noodles) // ? Output: บะหมี่

// ============================================================================ */

class Food {
  var category: String

  init() {
    category = ""  
  }

  init?(category: String) {
    if category.isEmpty { return nil }
    self.category = category
  }
}

class Yentafo: Food {
  var noodles: String

  override init() {
    noodles = "บะหมี่"
    super.init(category: "ก๋วยเตี๋ยว")!
  }

  override init?(category: String) {
    noodles = "บะหมี่"
    super.init(category: category)
  }
}

let yentafo = Yentafo()
print(yentafo.category) // ? Output: ก๋วยเตี๋ยว
print(yentafo.noodles) // ? Output: บะหมี่

if let yentafo = Yentafo(category: "ก๋วยเตี๋ยวน้ำ") {
  print(yentafo.category) // ? Output: ก๋วยเตี๋ยวน้ำ
  print(yentafo.noodles) // ? Output: บะหมี่
}

// ============================================================================ */

class Food {
  var category: String

  init?(category: String) {
    if category.isEmpty { return nil }
    self.category = category
  }
}

class Yentafo: Food {
  var noodles: String

  init(noodles: String) {
    self.noodles = noodles
    super.init(category: "ก๋วยเตี๋ยว") // !error: a non-failable initializer cannot chain to failable initializer 'init(category:)' written with 'init?'
  }
}

// ============================================================================ */

class Food {
  var category: String

  init?(category: String) {
    if category.isEmpty { return nil }
    self.category = category
  }
}

class Yentafo: Food {
  var noodles: String

  init(noodles: String) {
    self.noodles = noodles
    super.init(category: "ก๋วยเตี๋ยว")!
  }
}

let yentafo = Yentafo(noodles: "เส้นเล็ก")
print(yentafo.category) // ? Output: ก๋วยเตี๋ยว
print(yentafo.noodles) // ? Output: เส้นเล็ก

/* ---------------------------------------------------------------------------- */

// * The init! Failable Initializer * //

class Food {
  var category: String

  init!(category: String) {
    if category.isEmpty { return nil }
    self.category = category
  }
}

class Yentafo: Food {
  var noodles: String

  init(noodles: String) {
    self.noodles = noodles
    super.init(category: "ก๋วยเตี๋ยว")
  }
}

let yentafo = Yentafo(noodles: "เส้นเล็ก")
print(yentafo.category) // ? Output: ก๋วยเตี๋ยว
print(yentafo.noodles) // ? Output: เส้นเล็ก

// ============================================================================ */

class Food {
  var category: String

  init?(category: String) {
    if category.isEmpty { return nil }
    self.category = category
  }
}

class Yentafo: Food {
  var noodles: String

  override init!(category: String) {
    noodles = "บะหมี่"
    super.init(category: category)
  }
}

if let yentafo = Yentafo(category: "ก๋วยเตี๋ยวน้ำ") {
  print(yentafo.category) // ? Output: ก๋วยเตี๋ยวน้ำ
  print(yentafo.noodles) // ? Output: บะหมี่
}

if let yentafo = Yentafo(category: "") {
  print(yentafo.category) 
  print(yentafo.noodles)
} else {
  print("ข้อมูลไม่ครบ") // ? Output: ข้อมูลไม่ครบ
}

/* ---------------------------------------------------------------------------- */

// * Required Initializers * //

class Color {
  var r = 0
  var g = 0
  var b = 0
  
  required init(r: Int, g: Int, b: Int) { 
    self.r = r
    self.g = g
    self.b = b
  }

  func show() {
    print("R: \(r) | G: \(g) | B: \(b)")
  }
}

// ============================================================================ */

class ColorWithAlpha: Color {
  var alpha: Double

  init(r: Int, g: Int, b: Int) { // ! error: 'required' modifier must be present on all overrides of a required initializer
    alpha = 1.0
    super.init(r: r, g: g, b: b)
  }

  override func show() {
    print("R: \(r) | G: \(g) | B: \(b) | A: \(alpha)")
  }
}

// ============================================================================ */

class ColorWithAlpha: Color {
  var alpha: Double

  required init(r: Int, g: Int, b: Int, a: Double) { // ! error: 'required' initializer 'init(r:g:b:)' must be provided by subclass of 'Color'
    alpha = a
    super.init(r: r, g: g, b: b)
  }

  override func show() {
    print("R: \(r) | G: \(g) | B: \(b) | A: \(alpha)")
  }
}

// ============================================================================ */

class ColorWithAlpha: Color {
  var alpha: Double

  required init(r: Int, g: Int, b: Int) { 
    alpha = 1.0
    super.init(r: r, g: g, b: b)
  }

  override func show() {
    print("R: \(r) | G: \(g) | B: \(b) | A: \(alpha)")
  }
}

let cyan = ColorWithAlpha(r: 1, g: 255, b: 255)
cyan.show() // ? Output R: 1 | G: 255 | B: 255 | A: 1.0

/* ---------------------------------------------------------------------------- */

// * Setting a Default Property Value with a Closure or Function * //

class Color {
  var red: Int = {
    var input: Int?
    repeat {
      
      print("R: ", terminator: "")
      input = Int(readLine()!)

      if input == nil || input! < 0 || input! > 255 {
        print("ป้อนค่าสีที่ถูกต้อง\n ") 
      }

    } while input == nil || input! < 0 || input! > 255

    return input!
  }()

  var green: Int = {
    var input: Int?
    repeat {
      
      print("G: ", terminator: "")
      input = Int(readLine()!)

      if input == nil || input! < 0 || input! > 255 {
        print("ป้อนค่าสีที่ถูกต้อง\n ") 
      }

    } while input == nil || input! < 0 || input! > 255

    return input!
  }()

  var blue: Int = {
    var input: Int?
    repeat {
      
      print("B: ", terminator: "")
      input = Int(readLine()!)

      if input == nil || input! < 0 || input! > 255 {
        print("ป้อนค่าสีที่ถูกต้อง\n ") 
      }

    } while input == nil || input! < 0 || input! > 255

    return input!
  }()
}

let cyan = Color();
/*
  ? Output:
  R: 1
  G: 255
  B: 255
  R: 1 | G: 255 | B: 255
*/

print("R: \(cyan.red) | G: \(cyan.green) | B: \(cyan.blue)") // ? Output: R: 1 | G: 255 | B: 255

/* ---------------------------------------------------------------------------- */