/*
  /* COS2212 | 16 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Functions */
*/

/* ----------------------------------------------------------------------------------- */

// * Defining and Calling Functions * //
print("\n \n---------- Defining and Calling Functions ---------- \n ")

func powerTwo(number: Double) -> Double {
  return number * number
}

print(powerTwo(number: 1)) // ? Output: 1.0
print(powerTwo(number: 4.5)) // ? Output: 20.25
print(powerTwo(number: 0.10)) // ? Output: 0.010000000000000002

/* ----------------------------------------------------------------------------------- */

// * Functions Without Parameters * //
print("\n \n---------- Functions Without Parameters ---------- \n ")

func pi() -> Double {
  return 22/7
}

print(pi()) // ? Output: 3.142857142857143 

/* ----------------------------------------------------------------------------------- */

// * Functions With Multiple Parameters * //
print("\n \n---------- Functions With Multiple Parameters ---------- \n ")

func power(number: Int, by: Int) -> Int {
  var sum = 1

  for _ in 0..<by {
    sum *= number
  }

  return sum
}

print(power(number: 2, by: 8)) // ? Output: 256
print(power(number: 8, by: 8)) // ? Output: 16777216
print(power(number: 0, by: 10)) // ? Output: 0
print(power(number: 1, by: 0)) // ? Output: 1

/* ----------------------------------------------------------------------------------- */

// * Functions Without Return Values * //
print("\n \n---------- Functions Without Return Values ---------- \n ")

func printAreaOfCircle(radius: Double) {
  print(pi()*powerTwo(number: radius))
}

printAreaOfCircle(radius: 6); // ? Output: 113.14285714285714
printAreaOfCircle(radius: 8.5); // ? Output: 227.07142857142856
printAreaOfCircle(radius: 0); // ? Output: 0.0


func printBE(CE: Int) -> Int {
  let BE = CE + 543;

  print("ปี ค.ศ.\(CE) = ปี พ.ศ. \(BE)")
  return BE 
}

func printBEWithoutResult(CE: Int) {
  let _ = printBE(CE: CE)
}

printBE(CE: 2024);  
/* 
  ! warning: result of call to 'printBE(CE:)' is unused
  ? Output: ปี ค.ศ.2024 = ปี พ.ศ. 2567
*/

printBEWithoutResult(CE: 2030) // ? Output: ค.ศ.2030 = ปี พ.ศ. 2573

/* ----------------------------------------------------------------------------------- */

// * Functions with Multiple Return Values * //
print("\n \n---------- Functions with Multiple Return Values ---------- \n ")

func getFullName(id: String) -> (firstName: String, lastName: String) {

  switch id { // ? Output: 
    case "5001":
      return ("ใจดี", "มีสุข")
  
    case "5002":
      return ("สมชาย", "มีสุข")

    default:
      return ("-", "-")
  }
}

var fullName = getFullName(id: "5001");
print("ชื่อ: \(fullName.firstName), นามสกุล: \(fullName.lastName)") // ? Output: ชื่อ: ใจดี, นามสกุล: มีสุข

fullName = getFullName(id: "5002");
print("ชื่อ: \(fullName.firstName), นามสกุล: \(fullName.lastName)") // ? Output: ชื่อ: สมชาย, นามสกุล: มีสุข

fullName = getFullName(id: "5003");
print("ชื่อ: \(fullName.firstName), นามสกุล: \(fullName.lastName)") // ? Output: ชื่อ: -, นามสกุล: -
print("\n ")


// * Optional Tuple Return Types
func getStudentName(id: String) -> (firstName: String, lastName: String)? {

  switch id { // ? Output: 
    case "5001":
      return ("ใจดี", "มีสุข")
  
    case "5002":
      return ("สมชาย", "มีสุข")

    default:
      return nil
  }
}

if let fullName = getStudentName(id: "5001") { // ? Output: ชื่อ: ใจดี, นามสกุล: มีสุข
  print("ชื่อ: \(fullName.firstName), นามสกุล: \(fullName.lastName)") 
} else {
  print("ไม่พบข้อมูล")
}

if let fullName = getStudentName(id: "5002") { // ? Output: ชื่อ: สมชาย, นามสกุล: มีสุข
  print("ชื่อ: \(fullName.firstName), นามสกุล: \(fullName.lastName)") 
} else {
  print("ไม่พบข้อมูล")
}

if let fullName = getStudentName(id: "5003") { // ? Output: ไม่พบข้อมูล
  print("ชื่อ: \(fullName.firstName), นามสกุล: \(fullName.lastName)") 
} else {
  print("ไม่พบข้อมูล")
}

/* ----------------------------------------------------------------------------------- */

// * Functions With an Implicit Return * //
print("\n \n---------- Functions With an Implicit Return ---------- \n ")

func piWithImplicitReturn() -> Double {
  22/7
}

print(piWithImplicitReturn()) // ? Output: 3.142857142857143

/* ----------------------------------------------------------------------------------- */

// * Function Argument Labels and Parameter Names * //
print("\n \n---------- Function Argument Labels and Parameter Names ---------- \n ")

func welcome(firstName: String, lastName: String) {
  print("ยินดีต้อนรับ \(firstName) \(lastName)")
}

// welcome(lastName: "มีสุข", firstName: "ใจดี") // ! error: argument 'firstName' must precede argument 'lastName'
welcome(firstName: "ใจดี", lastName: "มีสุข") // ? Output: ยินดีต้อนรับ ใจดี มีสุข

/* ----------------------------------------------------------------------------------- */

// * Specifying Argument Labels * //
print("\n \n---------- Specifying Argument Labels ---------- \n ")

func goodbye(for name: String) -> String {
  "bye bye \(name)"
}

print(goodbye(for: "John")) // ? Output: bye bye John

/* ----------------------------------------------------------------------------------- */

// * Omitting Argument Labels * //
print("\n \n---------- Omitting Argument Labels ---------- \n ")

func getTotalPrice(_ quantity: Int, _ price: Double) -> Double {
  Double(quantity) * price
}

print("ราคารวม \(getTotalPrice(5, 15.25))") // ? Output: ราคารวม 76.25

/* ----------------------------------------------------------------------------------- */

// * Default Parameter Values * //
print("\n \n---------- Default Parameter Values ---------- \n ")

func getPricePerVolume(volume: Double = 1.0, price: Double) -> Double {
  price / volume
}

print("ราคาต่อหน่วย = \(getPricePerVolume(price: 20))") // ? Output: ราคาต่อหน่วย = 20.0
print("ราคาต่อหน่วย = \(getPricePerVolume(volume: 500, price: 20))") // ? Output: ราคาต่อหน่วย = 0.04

/* ----------------------------------------------------------------------------------- */

// * Variadic Parameters * //
print("\n \n---------- Variadic Parameters ---------- \n ")

func welcomeGroup(_ names: String...) {
  for name in names {
    print("ยินดีต้อนรับคุณ\(name)")
  }
}

welcomeGroup("สมหมาย", "สมชาย", "สมใจ")
/* 
  ? Output:
  ยินดีต้อนรับคุณสมหมาย
  ยินดีต้อนรับคุณสมชาย
  ยินดีต้อนรับคุณสมใจ
*/

/* ----------------------------------------------------------------------------------- */

// * In-Out Parameters * //
print("\n \n---------- In-Out Parameters ---------- \n ")

func addScore(score: inout Int) {
  score += 5;
}

// let score = 0;
// addScore(score: &score) // ! error: cannot pass immutable value as inout argument: 'score' is a 'let' constant

var score = 0;
print(score) // ? Output: 0

addScore(score: &score)
print(score) // ? Output: 5

/* ----------------------------------------------------------------------------------- */

// * Using Function Types * //
print("\n \n---------- Using Function Types ---------- \n ")

func convertCEToBE(CE: Int) -> Int { CE + 543 }
func convertBEToCE(BE: Int) -> Int { BE - 543 }

var convertEraFunction: (Int) -> Int = convertCEToBE

print(convertEraFunction(2024)) // ? Output: 2567

convertEraFunction = convertBEToCE
print(convertEraFunction(2567)) // ? Output: 2024

var convertEra = convertCEToBE
print(convertEraFunction(2002)) // ? Output: 2545

/* ----------------------------------------------------------------------------------- */

// * Function Types as Parameter Types * //
print("\n \n---------- Function Types as Parameter Types ---------- \n ")

func convertEra(function: (Int) -> Int, year: Int) -> Int {
  function(year)
}

print(convertEra(function: convertCEToBE, year: 2019)) // ? Output: 2562
print(convertEra(function: convertBEToCE, year: 2562)) // ? Output: 2019

/* ----------------------------------------------------------------------------------- */

// * Function Types as Return Types * //
print("\n \n---------- Function Types as Return Types ---------- \n ")

func activeStatus(name: String) -> Bool {
  print("คุณ\(name) ได้เข้าใช้งานระบบแล้ว")
  return true
}

func inactiveStatus(name: String) -> Bool {
  print("คุณ\(name) ได้ออกจากการใช้งานระบบแล้ว")
  return false
}

func switchStatus(status: Bool) -> (String) -> Bool {
  status ? inactiveStatus : activeStatus
}

var userStatus = false;
var selectStatus = switchStatus(status: userStatus);
print(userStatus) // ? Output: false

userStatus = selectStatus("สมชาย");
print(userStatus) 
/* 
  ? Output: 
  คุณสมชาย ได้เข้าใช้งานระบบแล้ว
  true
*/

selectStatus = switchStatus(status: userStatus);
userStatus = selectStatus("สมชาย");
print(userStatus)
/* 
  ? Output: 
  คุณสมชาย ได้ออกจากการใช้งานระบบแล้ว
  false
*/

/* ----------------------------------------------------------------------------------- */

// * Nested Functions * //
print("\n \n---------- Nested Functions ---------- \n ")

func convertEra(type: String, year: Int) -> Int {
  func convertCEToBE(CE: Int) -> Int { CE + 543 }
  func convertBEToCE(BE: Int) -> Int { BE - 543 }
  
  return (type == "CEToBE") ? convertCEToBE(CE: year) : convertBEToCE(BE: year)
}

print(convertEra(type: "CEToBE", year: 2010)) // ? Output: 2553
print(convertEra(type: "BEToCE", year: 2553)) // ? Output: 2010

/* ----------------------------------------------------------------------------------- */