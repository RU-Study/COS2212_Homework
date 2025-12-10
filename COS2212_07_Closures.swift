/*
  /* COS2212 | 23 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Closures */
*/

/* ----------------------------------------------------------------------------------- */

// * The Sorted Method * //
print("\n \n---------- The Sorted Method ---------- \n ")

func sortedInt(_ value1: Int, _ value2: Int) -> Bool {
  return value1 > value2
}

let arrayInt = [5, 7, 5, 3, 1, 10]
var shortedArrayInt = arrayInt.sorted(by: sortedInt)

print(arrayInt) // ? Output: [5, 7, 5, 3, 1, 10]
print(shortedArrayInt) // ? Output: [10, 7, 5, 5, 3, 1]

/* ----------------------------------------------------------------------------------- */

// * Closure Expression Syntax * //
print("\n \n---------- Closure Expression Syntax ---------- \n ")

shortedArrayInt = arrayInt.sorted(by: {(_ value1: Int, _ value2: Int) -> Bool in
  return value1 > value2
})

print(arrayInt) // ? Output: [5, 7, 5, 3, 1, 10]
print(shortedArrayInt) // ? Output: [10, 7, 5, 5, 3, 1]
print("\n ")

shortedArrayInt = arrayInt.sorted(by: {(_ value1: Int, _ value2: Int) -> Bool in return value1 > value2})
print(arrayInt) // ? Output: [5, 7, 5, 3, 1, 10]
print(shortedArrayInt) // ? Output: [10, 7, 5, 5, 3, 1]

/* ----------------------------------------------------------------------------------- */

// * Inferring Type From Context * //
print("\n \n---------- Inferring Type From Context ---------- \n ")

shortedArrayInt = arrayInt.sorted(by: {value1, value2 in return value1 > value2})
print(arrayInt) // ? Output: [5, 7, 5, 3, 1, 10]
print(shortedArrayInt) // ? Output: [10, 7, 5, 5, 3, 1]

/* ----------------------------------------------------------------------------------- */

// * Implicit Returns from Single-Expression Closures * //
print("\n \n---------- Implicit Returns from Single-Expression Closures ---------- \n ")

shortedArrayInt = arrayInt.sorted(by: {value1, value2 in value1 > value2})
print(arrayInt) // ? Output: [5, 7, 5, 3, 1, 10]
print(shortedArrayInt) // ? Output: [10, 7, 5, 5, 3, 1]

/* ----------------------------------------------------------------------------------- */

// * Shorthand Argument Names * //
print("\n \n---------- Shorthand Argument Names ---------- \n ")

shortedArrayInt = arrayInt.sorted(by: { $0 > $1 })
print(arrayInt) // ? Output: [5, 7, 5, 3, 1, 10]
print(shortedArrayInt) // ? Output: [10, 7, 5, 5, 3, 1]

/* ----------------------------------------------------------------------------------- */

// * Operator Methods * //
print("\n \n---------- Operator Methods ---------- \n ")

shortedArrayInt = arrayInt.sorted(by: > )
print(arrayInt) // ? Output: [5, 7, 5, 3, 1, 10]
print(shortedArrayInt) // ? Output: [10, 7, 5, 5, 3, 1]

/* ----------------------------------------------------------------------------------- */

// * Trailing Closures * //
print("\n \n---------- Trailing Closures ---------- \n ")

shortedArrayInt = arrayInt.sorted() {value1, value2 in value1 > value2}
print(arrayInt) // ? Output: [5, 7, 5, 3, 1, 10]
print(shortedArrayInt) // ? Output: [10, 7, 5, 5, 3, 1]
print("\n ")

shortedArrayInt = arrayInt.sorted{value1, value2 in value1 > value2}
print(arrayInt) // ? Output: [5, 7, 5, 3, 1, 10]
print(shortedArrayInt) // ? Output: [10, 7, 5, 5, 3, 1]
print("\n ")

let cafeMenu: [String: Int] = [
  "กาแฟ": 60,
  "โกโก้": 50,
  "ชาไทย": 50,
  "แซนวิช": 45,
  "ครัวซอง": 55
]

var order = ["กาแฟ", "แซนวิช"]
var price = order.map{ (menu) -> Int in cafeMenu[menu] ?? 0 }
print(price) // ? Output: [60, 45]

order = ["กาแฟ", "แซนวิช", "ครัวซอง", "โกโก้", "ชาไทย"]
price = order.map{ (menu) -> Int in cafeMenu[menu] ?? 0 }
print(price) // ? Output: [60, 45, 55, 50, 50]

order = ["ชาไทย", "ขนมปัง"]
price = order.map{ (menu) -> Int in cafeMenu[menu] ?? 0 }
print(price) // ? Output: [50, 0]
print("\n ")


func checkingOrder(name menu: String, success: (String, Int) -> Void, fail: (String) -> Void) {
  if let price = cafeMenu[menu] {
    success(menu, price)
  } else {
    fail(menu)
  }
}

print("\n \n==============================\n ")

var totalPrice = 0;
for menu in order {
  checkingOrder(name: menu) { (menuName, price) in
    
    totalPrice += price
    print("\(menuName) ราคา ฿\(price)")
    
  } fail: { menuName in
    print("ร้านของเราไม่มีเมนู: \(menuName)")
  }
}
print("ราคารวมทั้งหมด ฿\(totalPrice)")
/*
  ? Output:
  ชาไทย ราคา ฿50
  ร้านของเราไม่มีเมนู: ขนมปัง
  ราคารวมทั้งหมด ฿50
*/

print("\n \n==============================\n ")

totalPrice = 0;
order = ["กาแฟ", "แซนวิช", "ครัวซอง", "โกโก้", "ชาไทย"]
for menu in order {
  checkingOrder(name: menu) { (menuName, price) in
    
    totalPrice += price
    print("\(menuName) ราคา ฿\(price)")
    
  } fail: { menuName in
    print("ร้านของเราไม่มีเมนู: \(menuName)")
  }
}
print("ราคารวมทั้งหมด ฿\(totalPrice)")
/*
  ? Output:
  กาแฟ ราคา ฿60
  แซนวิช ราคา ฿45
  ครัวซอง ราคา ฿55
  โกโก้ ราคา ฿50
  ชาไทย ราคา ฿50
  ราคารวมทั้งหมด ฿260
*/

/* ----------------------------------------------------------------------------------- */

// * Capturing Values * //
print("\n \n---------- Capturing Values ---------- \n ")

func power(by number: Int) -> () -> Int {
  var sum = 1;

  func multiply() -> Int {
    sum *= number

    return sum;
  }

  return multiply
}

let powerOfTwo = power(by: 2);

print(powerOfTwo()) // ? Output: 2
print(powerOfTwo()) // ? Output: 4
print(powerOfTwo()) // ? Output: 8
print(powerOfTwo()) // ? Output: 16
print(powerOfTwo()) // ? Output: 32
print("\n ")

let powerOfFive = power(by: 5);
print(powerOfFive()) // ? Output: 5
print(powerOfFive()) // ? Output: 25
print(powerOfFive()) // ? Output: 125
print(powerOfFive()) // ? Output: 625
print(powerOfFive()) // ? Output: 3125

print(powerOfTwo()) // ? Output: 64

/* ----------------------------------------------------------------------------------- */

// * Closures Are Reference Types * //
print("\n \n---------- Closures Are Reference Types ---------- \n ")

let newPowerOfTwo = powerOfTwo

print(newPowerOfTwo()) // ? Output: 128
print(powerOfTwo()) // ? Output: 256

/* ----------------------------------------------------------------------------------- */

// * Escaping Closures * //
print("\n \n---------- Escaping Closures ---------- \n ")

var colorHandlers: [() -> Void] = []

func setColorWithEscapingClosure(function: @escaping () -> Void) {
  colorHandlers.append(function)
}

class Color {
  var code = "#FF0000"

  func setColor(colorCode: String) {
    setColorWithEscapingClosure { self.code = colorCode }
  }
}

var myColor = Color()
myColor.setColor(colorCode: "#FFFF00")
print(myColor.code) // ? Output: #FF0000

myColor.setColor(colorCode: "#0000FF")
print(myColor.code) // ? Output: #FF0000


for function in colorHandlers {
  function()
  print(myColor.code)

  /*
    ? Output:
    #FFFF00
    #0000FF
  */
}

print(myColor.code) // ? Output: #0000FF

class NewColor {
  var code = "#FFFF00"

  func setColor(colorCode: String) {
    setColorWithEscapingClosure { [self] in code = colorCode }
  }
}

var myNewColor = NewColor()
myNewColor.setColor(colorCode: "#FF0000")
print(myNewColor.code) // ? Output: #FFFF00

colorHandlers.first?()
print(myNewColor.code) // ? Output: #FF0000

/* 
! error: escaping closure captures mutating 'self' parameter

struct ColorStruct {
  var code = "#00FF00"
  
  mutating func setColor(colorCode: String) {
    setColorWithEscapingClosure { code = colorCode }
  }
}
*/

/*
! error: cannot assign to property: 'self' is immutable

struct ColorStruct {
  var code = "#00FF00"
  
  mutating func setColor(colorCode: String) {
    setColorWithEscapingClosure { code = colorCode }
  }
}
*/

/* 
! error: escaping closure captures mutating 'self' parameter

struct ColorStruct {
  var code = "#00FF00"
  
  mutating func setColor(colorCode: String) {
    setColorWithEscapingClosure { self.code = colorCode }
  }
}
*/

/* ----------------------------------------------------------------------------------- */

// * Auto Closures * //
print("\n \n---------- Auto Closures ---------- \n ")

var score = 10;

func addScore() -> Int {
  score += 2
  return score
}

func removeScore() -> Int {
  score -= 2
  return score
}

func setAndShowScore(type function: @autoclosure () -> Int) {
  print("คะแนนปัจจุบันคือ \(function()) คะแนน") 
}

print("คะแนนปัจจุบันคือ \(score) คะแนน") // ? Output: คะแนนปัจจุบันคือ 10 คะแนน
setAndShowScore(type: addScore()) // ? Output: คะแนนปัจจุบันคือ 12 คะแนน
setAndShowScore(type: addScore()) // ? Output: คะแนนปัจจุบันคือ 14 คะแนน

setAndShowScore(type: removeScore()) // ? Output: คะแนนปัจจุบันคือ 12 คะแนน
setAndShowScore(type: removeScore()) // ? Output: คะแนนปัจจุบันคือ 10 คะแนน


var scoreHandlers: [() -> Int] = []

func setAndShowScoreWithEscaping(type function: @escaping @autoclosure () -> Int) {
  scoreHandlers.append(function) 
}

print("คะแนนปัจจุบันคือ \(score) คะแนน") // ? Output: คะแนนปัจจุบันคือ 10 คะแนน

setAndShowScoreWithEscaping(type: removeScore())
setAndShowScoreWithEscaping(type: removeScore())
print("คะแนนปัจจุบันคือ \(score) คะแนน") // ? Output: คะแนนปัจจุบันคือ 10 คะแนน

for function in scoreHandlers {
  print("คะแนนปัจจุบันคือ \(function()) คะแนน")
}
/*
  ? Output: 
  คะแนนปัจจุบันคือ 8 คะแนน
  คะแนนปัจจุบันคือ 6 คะแนน
*/

/* ----------------------------------------------------------------------------------- */