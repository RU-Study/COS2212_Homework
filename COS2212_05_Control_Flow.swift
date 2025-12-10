/*
  /* COS2212 | 16 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Control Flow */
*/

/* ----------------------------------------------------------------------------------- */

// * For-In Loops * //
print("\n \n---------- For-In Loops ---------- \n ")

let oddNumber = [1, 3, 5, 7, 9]
for number in oddNumber {
  print(number, terminator: ", ") // ? Output: 1, 3, 5, 7, 9,
}
print("\n ")

let provinces = ["BKK": "Bangkok", "KBI": "Krabi", "CMI": "Chiang Mai"]
for (abbreviation, province) in provinces {
  print("\(abbreviation): \(province)")

  /*
    ? Output:
    KBI: Krabi
    BKK: Bangkok
    CMI: Chiang Mai
  */
}
print("\n ")

for number in 1...10 {
  print(number, terminator: ", ") // ? Output: 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 
}
print("\n ")

var sum = 0;
for _ in 1...10 {
  sum += 2;
}
print(sum) // ? Output: 20
print("\n ")

for number in 1..<sum {
  print(number, terminator: ", ") // ? Output: 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19,
}
print("\n ")

for number in stride(from: 0, to: sum, by: 2) {
  print(number, terminator: ", ") // ? Output:  0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 
}
print("\n ")

for number in stride(from: 0, through: sum, by: 2) {
  print(number, terminator: ", ") // ? Output: 0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 
}
print("\n ")

/* ----------------------------------------------------------------------------------- */

// * While * //
print("\n \n---------- While ---------- \n ")

var goalNumber = 5, deadNumber = 9, currentNumber = 0;

print("\n \n########## เริ่มเกม ##########\n ") // ? Output: ########## เริ่มเกม ##########

while currentNumber != goalNumber {
  
  currentNumber += 2;

  if currentNumber > 9 {
    currentNumber -= 9;
  }

  if currentNumber == goalNumber {
    print("คุณชนะ")
  } else if currentNumber == deadNumber {
    print("คุุณแพ้")
    currentNumber = goalNumber
  } else if currentNumber < goalNumber {
    print("\(currentNumber) น้อยกว่าเลขเป้าหมาย")
  } else {
    print("\(currentNumber) มากกว่าเลขเป้าหมาย")
  }

  /* 
    ? Output
    2 น้อยกว่าเลขเป้าหมาย
    4 น้อยกว่าเลขเป้าหมาย
    6 มากกว่าเลขเป้าหมาย
    8 มากกว่าเลขเป้าหมาย
    1 น้อยกว่าเลขเป้าหมาย
    3 น้อยกว่าเลขเป้าหมาย
    คุณชนะ
  */
}

print("\n \n########## จบเกม ##########\n ") // ? Output: ########## จบเกม ##########

/* ----------------------------------------------------------------------------------- */

// * Repeat-While * //
print("\n \n---------- Repeat-While ---------- \n ")

print("\n \n########## เริ่มเกม ##########\n ") // ? Output: ########## เริ่มเกม ##########

repeat {
  currentNumber += 2;

  if currentNumber > 9 {
    currentNumber -= 9;
  }

  if currentNumber == goalNumber {
    print("คุณชนะ")
  } else if currentNumber == deadNumber {
    print("คุุณแพ้")
    currentNumber = goalNumber
  } else if currentNumber < goalNumber {
    print("\(currentNumber) น้อยกว่าเลขเป้าหมาย")
  } else {
    print("\(currentNumber) มากกว่าเลขเป้าหมาย")
  }

  /* 
    ? Output
    7 มากกว่าเลขเป้าหมาย
    คุุณแพ้
  */

} while currentNumber != goalNumber

print("\n \n########## จบเกม ##########\n ") // ? Output: ########## จบเกม ##########

/* ----------------------------------------------------------------------------------- */

// * If * //
print("\n \n---------- If ---------- \n ")

var speedOnExpressway = 80, speedAlert = ""

if speedOnExpressway >= 110 { // ? Output: คุณใช้ความเร็วอยู่ในเกณฑ์
  print("คุณใช้ความเร็วเกินกำหนด")
} else if speedOnExpressway >= 90 {
  print("คุณใช้ความเร็วอยู่ในช่วงอนุโลมให้ใช้เกิน")
} else {
  print("คุณใช้ความเร็วอยู่ในเกณฑ์")
}

speedOnExpressway = 90
if speedOnExpressway >= 110 {
  speedAlert = "เกินกำหนด"
} else if speedOnExpressway >= 90 {
  speedAlert = "อยู่ในช่วงอนุโลมให้ใช้เกิน"
} else {
  speedAlert = "อยู่ในเกณฑ์"
}
print("คุณใช้ความเร็ว\(speedAlert)") // ? Output: คุณใช้ความเร็วอยู่ในช่วงอนุโลมให้ใช้เกิน


speedOnExpressway = 150
speedAlert = if speedOnExpressway >= 110 {
  "เกินกำหนด"
} else if speedOnExpressway >= 90 {
  "อยู่ในช่วงอนุโลมให้ใช้เกิน"
} else {
  "อยู่ในเกณฑ์"
}
print("คุณใช้ความเร็ว\(speedAlert)") // ? Output: คุณใช้ความเร็วเกินกำหนด

var trafficFines: Int? = if speedOnExpressway >= 110 {
  1000
} else {
  nil
}

if let fines = trafficFines {
  print("คุณต้องจ่ายค่าปรับจำนวน ฿\(fines)") // ? Output: คุณต้องจ่ายค่าปรับจำนวน ฿1000
}

trafficFines = if speedOnExpressway >= 110 {
  1000
} else {
  nil as Int?
}

if let fines = trafficFines {
  print("คุณต้องจ่ายค่าปรับจำนวน ฿\(fines)") // ? Output: คุณต้องจ่ายค่าปรับจำนวน ฿1000
}

/* ----------------------------------------------------------------------------------- */

// * Switch * //
print("\n \n---------- Switch ---------- \n ")

var lettersGrade = "A"; var numberGrade: Double?;

switch lettersGrade { // ? Output: 4.0
  case "A": 
    print(4.0)

  case "B+": 
    print(3.5)

  case "B": 
    print(3.0)

  case "C+": 
    print(2.5)

  case "C": 
    print(2.0)

  case "D+": 
    print(1.5)

  case "D": 
    print(1.0)

  case "F": 
    print(0)

  default: 
    print("ค่าไม่ถูกต้อง")
}

lettersGrade = "C";
switch lettersGrade {
  case "A": 
    numberGrade = 4.0

  case "B+": 
    numberGrade = 3.5

  case "B": 
    numberGrade = 3.0

  case "C+": 
    numberGrade = 2.5

  case "C": 
    numberGrade = 2.0

  case "D+": 
    numberGrade = 1.5

  case "D": 
    numberGrade = 1.0

  case "F": 
    numberGrade = 0.0

  default: 
    numberGrade = nil;
}

if let grade = numberGrade {
  print("\(lettersGrade) == \(grade)") // ? Output: C == 2.0
}

lettersGrade = "D"
numberGrade = switch lettersGrade {
  case "A": 4.0
  case "B+": 3.5
  case "B": 3.0
  case "C+": 2.5
  case "C": 2.0
  case "D+": 1.5
  case "D": 1.0
  case "F": 0.0
  default: nil
}

if let grade = numberGrade {
  print("\(lettersGrade) == \(grade)") // ? Output: D == 1.0
}

// * No Implicit Fallthrough 
/*
switch lettersGrade {
  case "A": // ! error: 'case' label in a 'switch' must have at least one executable statement
  case "a":
    numberGrade = 4.0

  case "B+": // ! error: 'case' label in a 'switch' must have at least one executable statement
  case "b+": 
    numberGrade = 3.5

  default: 
    numberGrade = nil;
}
*/

lettersGrade = "d+";
switch lettersGrade {
  case "A", "a": 
    numberGrade = 4.0

  case "B+", "b+": 
    numberGrade = 3.5

  case "B", "b": 
    numberGrade = 3.0

  case "C+", "c+": 
    numberGrade = 2.5

  case "C", "c": 
    numberGrade = 2.0

  case "D+", "d+": 
    numberGrade = 1.5

  case "D", "d": 
    numberGrade = 1.0

  case "F", "f": 
    numberGrade = 0.0

  default: 
    numberGrade = nil;
}

if let grade = numberGrade {
  print("\(lettersGrade) == \(grade)") // ? Output: d+ == 1.5
}

// * Interval Matching
var score = 72

switch score {
  case 80...100: 
    lettersGrade = "A"

  case 75...79: 
    lettersGrade = "B+"

  case 70...74: 
    lettersGrade = "B"

  case 65...69: 
    lettersGrade = "C+"

  case 60...64: 
    lettersGrade = "C"

  case 55...59: 
    lettersGrade = "D+"

  case 50...55: 
    lettersGrade = "D"

  case 0..<50: 
    lettersGrade = "F"

  default: 
    lettersGrade = "คะแนนไม่ถูกต้อง";
}

print(lettersGrade) // ? Output: B

score = 49
switch score {
  case 80...100: 
    lettersGrade = "A"

  case 75...79: 
    lettersGrade = "B+"

  case 70...74: 
    lettersGrade = "B"

  case 65...69: 
    lettersGrade = "C+"

  case 60...64: 
    lettersGrade = "C"

  case 55...59: 
    lettersGrade = "D+"

  case 50...55: 
    lettersGrade = "D"

  case 0..<50: 
    lettersGrade = "F"

  default: 
    lettersGrade = "คะแนนไม่ถูกต้อง";
}
print(lettersGrade) // ? Output: F

score = 120
switch score {
  case 80...100: 
    lettersGrade = "A"

  case 75...79: 
    lettersGrade = "B+"

  case 70...74: 
    lettersGrade = "B"

  case 65...69: 
    lettersGrade = "C+"

  case 60...64: 
    lettersGrade = "C"

  case 55...59: 
    lettersGrade = "D+"

  case 50...55: 
    lettersGrade = "D"

  case 0..<50: 
    lettersGrade = "F"

  default: 
    lettersGrade = "คะแนนไม่ถูกต้อง";
}
print(lettersGrade) // ? Output: คะแนนไม่ถูกต้อง

// * Tuples
var myTuples = ("a", "b")

switch myTuples { // ? Output: ("a", "b")
  case ("A", "a"):
    print("A")

  case ("B", "b"):
    print("B")

  case ("a"..."z", "a"..."z") :
    print(myTuples)

  default:
    print("ไม่อยู่ในเงื่อนไช")
}

// * Value Bindings
myTuples = ("A", "ก")
switch myTuples { // ? Output: A, ก
  case ("A", let b):
    print("A, \(b)")

  case (let a, "b"):
    print("\(a), b")

  case let (a, b) :
    print("\(a), \(b)")
}

// * Where
myTuples = ("A", "a")
switch myTuples { // ? Output: A < a
  case let (a, b) where a < b:
    print("\(a) < \(b)")

  case let (a, b) where a > b:
    print("\(a) > \(b)")

  case let (a, b) where a == b:
    print("\(a), \(b)")

  default:
    print("ไม่อยู่ในเงื่อนไช")
}

// * Compound Cases
var number = "๗"

switch number { // ? Output: เลขไทย
  case "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX":
    print("เลขโรมัน")
  
  case "๐", "๑", "๒", "๓", "๔", "๕", "๖", "๗", "๘", "๙":
    print("เลขไทย")

  default:
    print("เลขอื่น ๆ")
}

number = "0"
switch number { // ? Output: เลขอื่น ๆ
  case "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX":
    print("เลขโรมัน")
  
  case "๐", "๑", "๒", "๓", "๔", "๕", "๖", "๗", "๘", "๙":
    print("เลขไทย")

  default:
    print("เลขอื่น ๆ")
}

number = "VIII"
switch number { // ? Output: เลขโรมัน
  case "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX":
    print("เลขโรมัน")
  
  case "๐", "๑", "๒", "๓", "๔", "๕", "๖", "๗", "๘", "๙":
    print("เลขไทย")

  default:
    print("เลขอื่น ๆ")
}

/* ----------------------------------------------------------------------------------- */

// * Continue * //
print("\n \n---------- Continue ---------- \n ")

for number in 1...5 {
  if number == 3 {
    continue
  }

  print(number) 

  /*
    ? Output: 
    1
    2
    4
    5
  */
}

/* ----------------------------------------------------------------------------------- */

// * Break in a Loop Statement * //
print("\n \n---------- Break in a Loop Statement ---------- \n ")

for number in 1...5 {
  if number == 3 {
    break;
  }

  print(number) 

  /*
    ? Output: 
    1
    2
  */
}

/* ----------------------------------------------------------------------------------- */

// * Break in a Switch Statement * //
print("\n \n---------- Break in a Switch Statement ---------- \n ")

var optLettersGrade: String?
score = 120

switch score {
  case 80...100: 
    optLettersGrade = "A"

  case 75...79: 
    optLettersGrade = "B+"

  case 70...74: 
    optLettersGrade = "B"

  case 65...69: 
    optLettersGrade = "C+"

  case 60...64: 
    optLettersGrade = "C"

  case 55...59: 
    optLettersGrade = "D+"

  case 50...55: 
    optLettersGrade = "D"

  case 0..<50: 
    optLettersGrade = "F"

  default: 
    break
}

if let grade = optLettersGrade { // ? Output: คะแนนไม่ถูกต้อง
  print(grade)
} else {
  print("คะแนนไม่ถูกต้อง")
}

/* ----------------------------------------------------------------------------------- */

// * Fallthrough * //
print("\n \n---------- Fallthrough ---------- \n ")

var myChar: Character = "A"
var text = "";

switch myChar { 
  case "A", "E", "I", "O", "U":
    text += "เป็นสระและ"
    fallthrough

  default:
    text += "เป็นตัวอักษร"
}

print("\(myChar) \(text)") // ? Output: A เป็นสระและเป็นตัวอักษร

myChar = "B"; text = ""
switch myChar { 
  case "A", "E", "I", "O", "U":
    text += "เป็นสระและ"
    fallthrough

  default:
    text += "เป็นตัวอักษร"
}

print("\(myChar) \(text)") // ? Output: B เป็นตัวอักษร

/* ----------------------------------------------------------------------------------- */

// * Labeled Statements * //
print("\n \n---------- Labeled Statements ---------- \n ")

print("\n \n########## เริ่มเกม ##########\n ") // ? Output: ########## เริ่มเกม ##########
goalNumber = 3; deadNumber = 5; currentNumber = 0;

game: repeat {
  currentNumber += 2;

  if currentNumber > 9 {
    currentNumber -= 9;
  }

  switch currentNumber { // ? Output: 
    case goalNumber:
      print("คุณชนะ")
      continue game
  
    case deadNumber:
      print("คุุณแพ้")
      break game

    default: break
  }
  
  if currentNumber < goalNumber {
    print("\(currentNumber) น้อยกว่าเลขเป้าหมาย")
  } else {
    print("\(currentNumber) มากกว่าเลขเป้าหมาย")
  }

  /* 
    ? Output
    2 น้อยกว่าเลขเป้าหมาย
    4 มากกว่าเลขเป้าหมาย
    6 มากกว่าเลขเป้าหมาย
    8 มากกว่าเลขเป้าหมาย
    1 น้อยกว่าเลขเป้าหมาย
    คุณชนะ
  */

} while currentNumber != goalNumber

print("\n \n########## จบเกม ##########\n ") // ? Output: ########## จบเกม ##########

/* ----------------------------------------------------------------------------------- */

// * Early Exit * //
print("\n \n---------- Early Exit ---------- \n ")

func checkSpeed(เลขทะเบียน: String, speed: Int?) {

  print("\n \n##############################\n ")

  guard !เลขทะเบียน.isEmpty else {
    print("ไม่พบข้อมูลรถ")
    return
  }

  print("รถหมายเลขทะเบียน: \(เลขทะเบียน)")

  guard let ความเร็ว = speed else {
    print("ไม่พบข้อมูลความเร็ว")
    return
  }

  let speedAlert = if ความเร็ว >= 110 {
    "เกินกำหนด"
  } else if ความเร็ว >= 90 {
    "อยู่ในช่วงอนุโลมให้ใช้เกิน"
  } else {
    "อยู่ในเกณฑ์"
  }

  print("คุณใช้ความเร็ว\(speedAlert)")
  
  if ความเร็ว >= 110 {
    print("คุณต้องจ่ายค่าปรับจำนวน ฿1000") 
  }

  print("\n \n##############################")
}

checkSpeed(เลขทะเบียน: "", speed: 20);
/* 
  ? Output: 
  ##############################
 
  ไม่พบข้อมูลรถ
*/

checkSpeed(เลขทะเบียน: "กข 1234", speed: nil);
/* 
  ? Output: 
  ##############################
 
  รถหมายเลขทะเบียน: กข 1234
  ไม่พบข้อมูลความเร็ว
*/

checkSpeed(เลขทะเบียน: "กข 1234", speed: 80);
/* 
  ? Output: 
  ##############################
 
  รถหมายเลขทะเบียน: กข 1234
  คุณใช้ความเร็วอยู่ในเกณฑ์
  
  ##############################
*/

checkSpeed(เลขทะเบียน: "กข 4567", speed: 90);
/* 
  ? Output: 
  ##############################
 
  รถหมายเลขทะเบียน: กข 4567
  คุณใช้ความเร็วอยู่ในช่วงอนุโลมให้ใช้เกิน
  
  ##############################
*/

checkSpeed(เลขทะเบียน: "กข 7890", speed: 110);
/* 
  ? Output: 
  
  ##############################
  
  รถหมายเลขทะเบียน: กข 7890
  คุณใช้ความเร็วเกินกำหนด
  คุณต้องจ่ายค่าปรับจำนวน ฿1000
  
  ##############################
*/

/* ----------------------------------------------------------------------------------- */

// * Deferred Actions * //
print("\n \n---------- Deferred Actions ---------- \n ")

print(text) // ? Output: เป็นตัวอักษร
if !text.isEmpty { // ? Output: Hello
  defer {
    print(text)
  }
  text = "Hello"
}

if !text.isEmpty {
  defer {
    print("Good bye")
  }
  defer {
    print(text)
  }

  text = "Welcome"

  /* 
    ? Output: 
    Welcome
    Good bye
  */
}

/* ----------------------------------------------------------------------------------- */

// * Checking API Availability * //
print("\n \n---------- Checking API Availability ---------- \n ")

if #available(iOS 15, macOS 3, *) { // ? Output: พร้อมใช้งาน
  print("พร้อมใช้งาน")
} else {
  print("ไม่พร้อมใช้งาน")
}

if #unavailable(iOS 17) { // ? Output: 
  print("ไม่พร้อมใช้งาน")
} 

/* ----------------------------------------------------------------------------------- */