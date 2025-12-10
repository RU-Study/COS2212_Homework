/*
  /* COS2212 | 2 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* 1 ~ The Basics */
*/

/* ----------------------------------------------------------------------------------- */

// * Declaring Constants and Variables * //

let maxScore = 10;
let player1 = "Joey", player2 = "Zom";
var score = 5;

print(maxScore); // ? Output: 10
print(score); // ? Output: 5
print(player1); // ? Output: Joey
print(player2); // ? Output: Zom

score = 9;
print(score); // ? Output: 9

print(type(of: maxScore)); // ? Output: Int
print(type(of: player1)); // ? Output: String
print(type(of: player2)); // ? Output: String
print(type(of: score)); // ? Output: Int

// maxScore = 100; // ! error: cannot assign to value: 'maxScore' is a 'let' constant

/* ----------------------------------------------------------------------------------- */

// * Type Annotations * //

let maxSize: Int;
var averageScore: Double;
let redColorHex, greenColorHex, blueColorHex : String;

maxSize = 20;
averageScore = 55;
redColorHex = "#FF0000";
greenColorHex = "#00FF00";
blueColorHex = "#0000FF";

print(maxSize); // ? Output: 20
print(averageScore); // ? Output: 55.0
print("Red: ", redColorHex, "Green: ", greenColorHex, "Blue: ", blueColorHex); // ? Output: Red:  #FF0000 Green:  #00FF00 Blue:  #0000FF

averageScore = 54.08;
print(averageScore); // ? Output: 54.08

// maxSize = 20; // ! error: immutable value 'maxSize' may only be initialized once

/* ----------------------------------------------------------------------------------- */

// * Naming Constants and Variables * //

var ทดสอบ = "Test"; print(ทดสอบ) // ? Output: Test

ทดสอบ = player1
print(ทดสอบ) // ? Output: Joey

/* ----------------------------------------------------------------------------------- */

// * Integer Bounds * //

let minInt16 = Int16.min;
let maxInt16 = Int16.max;
 
print("Int16 :>> Min = ", minInt16, " & Max = ", maxInt16); // ? Output: Int16 :>> Min = -32768 & Max = 32767

/* ----------------------------------------------------------------------------------- */

// * Int * //

var myInt8: Int8; myInt8 = 127;
print(myInt8); // ? Output: 127

myInt8 = -128; 
print(myInt8); // ? Output: -128

// myInt8 = 128;  // ! error: integer literal '128' overflows when stored into 'Int8'
// myInt8 = -129; // ! error: integer literal '-129' overflows when stored into 'Int8'

/* ----------------------------------------------------------------------------------- */

// * UInt * //

var myUInt8: UInt8
myUInt8 = 255 // ? Output: 255
print(myUInt8)

myUInt8 = 0
print(myUInt8)  // ? Output: 0

// myUInt8 = 256; // ! error: negative integer '256' overflows when stored into unsigned type 'UInt8'
// myUInt8 = -1; // ! error: negative integer '-1' overflows when stored into unsigned type 'UInt8'

/* ----------------------------------------------------------------------------------- */

// * Floating-Point Numbers * //

var myFloat: Float;
var myDouble: Double;

myFloat = 2;
myDouble = 2;

print(myFloat)  // ? Output: 2.0
print(myDouble)  // ? Output: 2.0

myFloat = 3.14159265358979323846264338327950288419716939937510582097494459230;
myDouble = 3.14159265358979323846264338327950288419716939937510582097494459230;

print(myFloat)  // ? Output: 3.1415927
print(myDouble)  // ? Output: 3.141592653589793

/* ----------------------------------------------------------------------------------- */

// * Type Safety and Type Inference * //

var sum = 3 + 0.14;
print(sum); // ? Output: 3.14

// sum = "PI"; // ! error: cannot assign value of type 'String' to type 'Double'
// sum = maxScore + maxSize; // ! error: cannot assign value of type 'Int' to type 'Double'
// sum = maxScore + myInt8; // ! error: binary operator '+' cannot be applied to operands of type 'Int' and 'Int8'

sum += myDouble;
print(sum); // ? Output: 6.281592653589794

// sum += maxSize; // ! error: cannot convert value of type 'Int' to expected argument type 'Double'

/* ----------------------------------------------------------------------------------- */

// * Numeric Literals * //

let decInt = 13
let biInt = 0b1101
let octInt = 0o15
let hexInt = 0xD
let thaiPopulation = 66_090_475;
var total = decInt + octInt

print(type(of: decInt)); // ? Output: Int
print(type(of: biInt)); // ? Output: Int
print(type(of: octInt)); // ? Output: Int
print(type(of: hexInt)); // ? Output: Int
print(type(of: thaiPopulation)); // ? Output: Int

print(decInt); // ? Output: 13 
print(biInt); // ? Output: 13 
print(octInt); // ? Output: 13 
print(hexInt); // ? Output: 13 
print(thaiPopulation); // ? Output: 66090475
print(total); // ? Output: 26

/* ----------------------------------------------------------------------------------- */

// * Integer Conversion * //

let money: Int;

money = Int(200.05);
print(money) // ? Output: 200

var myInt16: Int16 = 128;
print(myInt16); // ? Output: 128

// myInt16 += myInt8; // ! error: cannot convert value of type 'Int8' to expected argument type 'Int16'
myInt16 += Int16(myInt8);
print(myInt16); // ? Output: 0

/* ----------------------------------------------------------------------------------- */

// * Integer and Floating-Point Conversion * //

sum += Double(maxSize);
print(sum); // ? Output: 26.281592653589794

// let totalMoney = money + sum; // ! error: binary operator '+' cannot be applied to operands of type 'Int' and 'Double
let totalMoney = Double(money) + sum;
print(totalMoney); // ? Output: 226.2815926535898

/* ----------------------------------------------------------------------------------- */

// * Type Aliases * //

typealias Text = String;

let name: Text = "สมชาย";
let surname: String = "ใจดี";
let fullName = name + surname; 

print(type(of: name)); // ? Output: String
print(name); // ? Output: สมชาย
print(surname); // ? Output: ใจดี
print(fullName); // ? Output: สมชายใจดี

/* ----------------------------------------------------------------------------------- */

// * Booleans * //

var loginStatus: Bool = false;

if loginStatus { // ? Output: Please login
  print("You are logged in");
} else {
  print("Please login");
}

loginStatus = true;

if loginStatus { // ? Output: You are logged in
  print("You are logged in");
} else {
  print("Please login");
}

// if name { // ! error: cannot convert value of type 'Text' (aka 'String') to expected condition type 'Bool'
//   print("Welcome ", name);
// }

if name != "" { // ? Output: Welcome  สมชาย
  print("Welcome ", name); 
}

/* ----------------------------------------------------------------------------------- */

// * Tuples * //

let userData1 = (name, surname, loginStatus);
let userData2 = (name: "สมหมาย", surname: "ซ้ายขวา", status: false, age: 20);

print(userData1); // ? Output: ("สมชาย", "ใจดี", true)
print(userData1.0); // ? Output: สมชาย
print(userData1.1); // ? Output: ใจดี
print(userData1.2); // ? Output: true

print(userData2); // ? Output: (name: "สมหมาย", surname: "ซ้ายขวา", status: false, age: 20)
print(userData2.name); // ? Output: สมหมาย
print(userData2.surname); // ? Output: ซ้ายขวา
print(userData2.status); // ? Output: false
print(userData2.age); // ? Output: 20

/* ----------------------------------------------------------------------------------- */

// * Optionals * //

var telString: String = "086-123-4567";
var telInt = Int(telString)

print(telInt)  // ? Output: nil
// print(telInt!) // ! error: Unexpectedly found nil while unwrapping an Optional value

telInt = Int("66891234567");
print(telInt)  // ? Output: Optional(66891234567)
print(telInt!) // ? Output: 66891234567

/* ----------------------------------------------------------------------------------- */

// * Nil * //

if telInt != nil {
  print(telInt!) // ? Output: 66891234567
}

telInt = Int("Hello");

if telInt != nil { // ? Output: Value is not Number
  print(telInt!)
} else {
  print("Value is not Number"); 
}

/* ----------------------------------------------------------------------------------- */

// * Optional Binding * //

if let tel = telInt { // ? Output: Value is not Number
  print("Number is: 0", tel); 
} else {
  print("Value is not Number"); 
}

if let tel = Int("0987654321") { // ? Output: Number is: 987654321
  print("Number is: ", tel); 
} else {
  print("Value is not Number"); 
}

if let chicken = Double("5.3"), let pig = Double("13.7"), pig > chicken { // ? Output: หมูมีน้ำหนักมากกว่าไก่
  print("หมูมีน้ำหนักมากกว่าไก่");
} else {
  print("Error");
}

if let chicken = Double("Hello"), let pig = Double("13.7"), pig > chicken { // ? Output: Error
  print("หมูมีน้ำหนักมากกว่าไก่");
} else {
  print("Error");
}

/* ----------------------------------------------------------------------------------- */

// * Providing a Fallback Value * //

var grade: String?;
print("Grade = ", (grade ?? "null")); // ? Output: null

grade = "A";
print("Grade = ", (grade ?? "null")); // ? Output: A


var point: Int?;
print("Point = ", (point ?? "0")); // ? Output: 0

point = 80;
print("Point = ", (point ?? "0")); // ? Output: 80

point = Int("A");
print("Point = ", (point ?? "0")); // ? Output: 0

/* ----------------------------------------------------------------------------------- */

// * Force Unwrapping * //
var maxUser = Int("100");

guard let maxUserUnWrap = maxUser else {
  fatalError("The value is not a number")
}

print(maxUserUnWrap); // ? Output: 100

maxUser = Int("one hundred");

// guard let maxUserUnWrap = maxUser else { 
//   fatalError("The value is not a number") // ? Output: The value is not a number
// }

/* ----------------------------------------------------------------------------------- */

// * Implicitly Unwrapped Optionals * //

var color: String! = "Navy";

if color != nil { 
  print(color!); // ? Output: Navy
}

color = nil;
// print(color!); // ! error: Unexpectedly found nil while unwrapping an Optional value

var moon: Int! = 1;

if moon != nil { // ? Output: The Earth has  1  moon
  print("The Earth has ", moon!, " moon");
}

moon = nil;
// print(moon!); // ! error: Unexpectedly found nil while unwrapping an Optional value

if let moon = moon { // ? Output: Value is not Number
  print("The Earth has ", moon, " moon"); 
} else {
  print("Value is not Number"); 
}

moon = 2;

if let moon = moon { // ? Output: The Earth has  2  moon
  print("The Earth has ", moon, " moon"); 
} else {
  print("Value is not Number"); 
}

moon += 3;
print("Moon = ", (moon ?? "0")); // ? Output: Moon = 5

var area: Double! = 16.5;

if area != nil { 
  print(area!); // ? Output: 16.5
}

area = nil;

if area != nil {
  print(area!); 
}

print("Area = ", (area ?? "0")); // ? Output: Area = 0

/* ----------------------------------------------------------------------------------- */

// * Debugging with Assertions * //

// assert(moon == 1) // ! Assertion failed
// assert(moon == 1, "The Earth has only 1 moon."); // ! Assertion failed: The Earth has only 1 moon.

// if moon == 1 { // ! Fatal error: The Earth has only 1 moon.
//   print("The Earth has 1 moon");
// } else {
//   assertionFailure("The Earth has only 1 moon.");
// }

assert(moon > 1);

moon = 1;

if moon == 1 { // ? Output: The Earth has 1 moon
  print("The Earth has 1 moon");
} else {
  assertionFailure("The Earth has only 1 moon.");
}

assert(moon >= 1);
// assert(moon > 2); // ! Assertion failed:
/* ----------------------------------------------------------------------------------- */

// * Enforcing Preconditions * //

var role = "user";

// precondition(role == "admin") // ! Precondition failed
// precondition(role == "admin", "You do not have permission") // ! Precondition failed: You do not have permission

role = "admin";
precondition(role == "admin", "You do not have permission")

print("Welcome"); // ? Output: Welcome

/* ----------------------------------------------------------------------------------- */