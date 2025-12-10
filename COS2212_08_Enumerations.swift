/*
  /* COS2212 | 23 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Enumerations */
*/

/* ----------------------------------------------------------------------------------- */

// * Enumeration Syntax * //
print("\n \n---------- Enumeration Syntax ---------- \n ")

enum Days {
  case sun
  case mon
  case tue
  case wed
  case thu
  case fir
  case sat
}

enum Months {
  case jan, feb, mar, apr, may, jun, jul, aug, sep, oct, nov, dec
}

var currentDay = Days.sun
print(currentDay) // ? Output: sun

currentDay = .mon
print(currentDay) // ? Output: mon

var currentMonth = Months.jan
print(currentMonth) // ? Output: jan

currentMonth = .jul
print(currentMonth) // ? Output: jul

/* ----------------------------------------------------------------------------------- */

// * Matching Enumeration Values with a Switch Statement * //
print("\n \n---------- Matching Enumeration Values with a Switch Statement ---------- \n ")

switch currentDay { // ? Output: วันนี้เป็นวันจันทร์
  case .sun: print("วันนี้เป็นวันอาทิตย์") 
  case .mon: print("วันนี้เป็นวันจันทร์") 
  case .tue: print("วันนี้เป็นวันอังคาร") 
  case .wed: print("วันนี้เป็นวันพุธ") 
  case .thu: print("วันนี้เป็นวันพฤหัสบดี") 
  case .fir: print("วันนี้เป็นวันศุกร์") 
  case .sat: print("วันนี้เป็นวันเสาร์") 
}

switch currentDay { // ? Output: วันนี้ไม่ใช่วันหยุด
  case .sun, .sat: print("วันนี้เป็นวันหยุด") 
  default: print("วันนี้ไม่ใช่วันหยุด") 
}

currentDay = .sat
switch currentDay { // ? Output: วันนี้เป็นวันเสาร์
  case .sun: print("วันนี้เป็นวันอาทิตย์") 
  case .mon: print("วันนี้เป็นวันจันทร์") 
  case .tue: print("วันนี้เป็นวันอังคาร") 
  case .wed: print("วันนี้เป็นวันพุธ") 
  case .thu: print("วันนี้เป็นวันพฤหัสบดี") 
  case .fir: print("วันนี้เป็นวันศุกร์") 
  case .sat: print("วันนี้เป็นวันเสาร์") 
}

switch currentDay { // ? Output: วันนี้เป็นวันหยุด
  case .sun, .sat: print("วันนี้เป็นวันหยุด") 
  default: print("วันนี้ไม่ใช่วันหยุด") 
}

/* ----------------------------------------------------------------------------------- */

// * Iterating over Enumeration Cases * //
print("\n \n---------- Iterating over Enumeration Cases ---------- \n ")

enum PrimaryColors: CaseIterable {
  case red, green, blue, white, black
}

print(PrimaryColors.allCases.count) // ? Output: 5
print(type(of: PrimaryColors.allCases)) // ? Output: Array<PrimaryColors>

for color in PrimaryColors.allCases {
  print(color, terminator: ", ") // ? Output: red, green, blue, white, black,
}

/* ----------------------------------------------------------------------------------- */

// * Associated Values * //
print("\n \n---------- Associated Values ---------- \n ")

enum Color {
  case name(String)
  case rgb(Int, Int, Int)
}

var redColor = Color.name("Red")
print(redColor) // ? Output: name("Red")

switch redColor { // ? Output: Red
  case .name(let colorName): 
    print(colorName) 
    
  case .rgb(let colorRed, let colorGreen, let colorBlue): 
    print("R: \(colorRed) G: \(colorGreen) B: \(colorBlue)") 
}

redColor = .rgb(255, 0, 0)
switch redColor { // ? Output: R: 255 G: 0 B: 0
  case let .name(colorName): 
    print(colorName) 
    
  case let .rgb(colorRed, colorGreen, colorBlue): 
    print("R: \(colorRed) G: \(colorGreen) B: \(colorBlue)") 
}

/* ----------------------------------------------------------------------------------- */

// * Raw Values * //
print("\n \n---------- Raw Values ---------- \n ")

enum Number: Int {
  case odd = 1 
  case even = 2
}

var five = Number.odd
print(five) // ? Output: odd
print(five.rawValue) // ? Output: 1

five = .even
print(five) // ? Output: even
print(five.rawValue) // ? Output: 2

/* ----------------------------------------------------------------------------------- */

// * Implicitly Assigned Raw Values * //
print("\n \n---------- Implicitly Assigned Raw Values ---------- \n ")

enum SpringMonths: Int {
  case apr = 4, may, jun
}

print(SpringMonths.apr) // ? Output: apr
print(SpringMonths.apr.rawValue) // ? Output: 4

print(SpringMonths.may) // ? Output: may
print(SpringMonths.may.rawValue) // ? Output: 5

print(SpringMonths.jun) // ? Output: jun
print(SpringMonths.jun.rawValue) // ? Output: 6

/*
enum FallMonth {
  case oct, nov, dec
}
print(FallMonth.oct.rawValue) // ! error: value of type 'FallMonth' has no member 'rawValue'
*/

enum FallMonth: String {
  case oct, nov, dec
}

print(FallMonth.oct) // ? Output: oct
print(FallMonth.oct.rawValue) // ? Output: oct

print(FallMonth.nov) // ? Output: nov
print(FallMonth.nov.rawValue) // ? Output: nov

print(FallMonth.dec) // ? Output: dec
print(FallMonth.dec.rawValue) // ? Output: dec

/* ----------------------------------------------------------------------------------- */

// * Initializing from a Raw Value * //
print("\n \n---------- Initializing from a Raw Value ---------- \n ")

var springMonth = SpringMonths(rawValue: 1)
print(springMonth) // ? Output: nil

springMonth = SpringMonths(rawValue: 4)
print(springMonth) // ? Output: Optional(main.SpringMonths.apr)

if let month = SpringMonths(rawValue: 4) { // ? Output: เดือนเมษายน
  
  switch month {
    case .apr: print("เดือนเมษายน")
    case .may: print("เดือนพฤษภาคม")
    case .jun: print("เดือนมิถุนายน")
  }

} else {
  print("เดือนนี้ไม่ได้อยู่ในฤดูใบไม่ผลิ")
}

if let month = SpringMonths(rawValue: 6) { // ? Output: เดือนมิถุนายน
  
  switch month {
    case .apr: print("เดือนเมษายน")
    case .may: print("เดือนพฤษภาคม")
    case .jun: print("เดือนมิถุนายน")
  }

} else {
  print("เดือนนี้ไม่ได้อยู่ในฤดูใบไม่ผลิ")
}

if let month = SpringMonths(rawValue: 5) { // ? Output: เดือนพฤษภาคม
  
  switch month {
    case .apr: print("เดือนเมษายน")
    case .may: print("เดือนพฤษภาคม")
    case .jun: print("เดือนมิถุนายน")
  }

} else {
  print("เดือนนี้ไม่ได้อยู่ในฤดูใบไม่ผลิ")
}

if let month = SpringMonths(rawValue: 1) { // ? Output: เดือนนี้ไม่ได้อยู่ในฤดูใบไม่ผลิ
  
  switch month {
    case .apr: print("เดือนเมษายน")
    case .may: print("เดือนพฤษภาคม")
    case .jun: print("เดือนมิถุนายน")
  }

} else {
  print("เดือนนี้ไม่ได้อยู่ในฤดูใบไม่ผลิ")
}

/* ----------------------------------------------------------------------------------- */

// * Recursive Enumerations * //
print("\n \n---------- Recursive Enumerations ---------- \n ")

indirect enum ArithmeticExpression {
  case number(Int)
  case minus(ArithmeticExpression, ArithmeticExpression)
  case fibonacci(ArithmeticExpression)
}

func evaluate(_ expression: ArithmeticExpression) -> Int {
  switch expression {
    case let .number(value):
      return value

    case let .minus(left, right):
      return evaluate(left) - evaluate(right)

    case let .fibonacci(number):
      let position = evaluate(number)

      if position == 1 || position == 2 {
        return 1;
      } else {
        let minus1 = ArithmeticExpression.minus(number, ArithmeticExpression.number(1))
        let minus2 = ArithmeticExpression.minus(number, ArithmeticExpression.number(2))
        let fibonacci1 = evaluate(ArithmeticExpression.fibonacci(minus1))
        let fibonacci2 = evaluate(ArithmeticExpression.fibonacci(minus2))

        return fibonacci1 + fibonacci2
      }
  }
}

let nine = ArithmeticExpression.number(9)
let fibonacci = ArithmeticExpression.fibonacci(nine)

print(evaluate(fibonacci)) // ? Output: 34

/* ----------------------------------------------------------------------------------- */