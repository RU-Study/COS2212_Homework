/*
  /* COS2212 | 9 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* 2 ~ Basic Operators */
*/

/* ----------------------------------------------------------------------------------- */

// * Assignment Operator * //
print("\n \n---------- Assignment Operator ---------- \n "); 

var myInt1 = 5, myInt2: Int;
print(myInt1); // ? Output: 5
// print(myInt2); // ! error: constant 'myInt2' used before being initialized

myInt2 = myInt1;
print(myInt2); // ? Output: 5


var myDouble1 = 1.25, myDouble2: Double;
print(myDouble1); // ? Output: 1.25

myDouble2 = myDouble1;
print(myDouble2); // ? Output: 1.25


let myString1 = "Two", myString2: String;
print(myString1); // ? Output: Two

myString2 = myString1;
print(myString2); // ? Output: Two


let myBool1 = true, myBool2: Bool;
print(myBool1); // ? Output: true

myBool2 = myBool1;
print(myBool2); // ? Output: true


let myTuples1 = (myInt1, myDouble1), myTuples2: (Int, Double);
print(myTuples1); // ? Output: (5, 1.25)
print(myTuples1.0); // ? Output: 5
print(myTuples1.1); // ? Output: 1.25

myTuples2 = (myInt2, myDouble2);
print(myTuples2); // ? Output: (5, 1.25)
print(myTuples2.0); // ? Output: 5
print(myTuples2.1); // ? Output: 1.25


var myOptionals1 = Bool("true"), myOptionals2: Bool?;
print(myOptionals1); // ? Output: Optional(true)
print(myOptionals2); // ? Output: nil

myOptionals2 = Bool("false");
print(myOptionals2); // ? Output: Optional(false)

myOptionals2 = myOptionals1;
print(myOptionals2); // ? Output: Optional(true)

print("\n \n"); 

/* ----------------------------------------------------------------------------------- */

// * Arithmetic Operators * //
print("\n \n---------- Arithmetic Operators ---------- \n "); 

print(myInt1 + myInt2); // ? Output: 10
print(myInt1 - myInt2); // ? Output: 0
print(myInt1 * myInt2); // ? Output: 25
print(myInt1 / myInt2); // ? Output: 1
print(myInt1 + 3 / 4 * myInt2); // ? Output: 5

print(myDouble1 + myDouble2); // ? Output: 2.5
print(myDouble1 - myDouble2); // ? Output: 0.0
print(myDouble1 * myDouble2); // ? Output: 1.5625
print(myDouble1 / myDouble2); // ? Output: 1.0
print(3.4 + myDouble2 / myDouble1 * 4.3); // ? Output: 7.699999999999999

print(myString1 + " " + myString2); // ? Output: Two Two

/* ----------------------------------------------------------------------------------- */

// * Remainder Operator * //
print("\n \n---------- Remainder Operator ---------- \n "); 

print(19 % 4); // ? Output: 3
print(19 % -4); // ? Output: 3
print(-19 % 4); // ? Output: -3
print(-19 % -4); // ? Output: -3

/* ----------------------------------------------------------------------------------- */

// * Unary Minus Operator & Unary Plus Operator * //
print("\n \n---------- Unary Minus Operator & Unary Plus Operator ---------- \n "); 

let unaryMinusInt = -myInt1;
print(unaryMinusInt); // ? Output: -5
print(-unaryMinusInt); // ? Output: 5
print(+unaryMinusInt); // ? Output: -5

myInt2 = -8;
let unaryPlusInt = +myInt2;
print(unaryPlusInt); // ? Output: -8
print(+unaryPlusInt); // ? Output: -8
print(-unaryPlusInt); // ? Output: 8 

let unaryMinusDouble = -myDouble1;
print(unaryMinusDouble); // ? Output: -1.25
print(-unaryMinusDouble); // ? Output: 1.25
print(+unaryMinusDouble); // ? Output: -1.25

myDouble2 = -5.21;
let unaryPlusDouble = +myDouble2;
print(unaryPlusDouble); // ? Output: -5.21
print(+unaryPlusDouble); // ? Output: -5.21
print(-unaryPlusDouble); // ? Output: 5.21

/* ----------------------------------------------------------------------------------- */

// * Compound Assignment Operators * //
print("\n \n---------- Compound Assignment Operators ---------- \n "); 

print(myInt1); // ? Output: 5
print(myInt2); // ? Output: -8 

myInt1 += 10;
myInt2 += myInt1;
print(myInt1); // ? Output: 15
print(myInt2); // ? Output: 7

myInt2 -= 10;
print(myInt2); // ? Output: -3

myInt1 *= 3;
print(myInt1); // ? Output: 45

myInt1 /= 3;
print(myInt1); // ? Output: 15

/* ----------------------------------------------------------------------------------- */

// * Comparison Operators * //
print("\n \n---------- Comparison Operators ---------- \n "); 

print(5 == 8); // ? Output: false
print(5 != 8); // ? Output: true
print(5 > 8); // ? Output: false
print(5 < 8); // ? Output: true
print(5 >= 8); // ? Output: false
print(5 <= 8); // ? Output: true
print("\n ");

print(8.5 == 5.8); // ? Output: false
print(8.5 != 5.8); // ? Output: true
print(8.5 > 5.8); // ? Output: true
print(8.5 < 5.8); // ? Output: false
print(8.5 >= 5.8); // ? Output: true
print(8.5 <= 5.8); // ? Output: false
print("\n ");

print("A" == "a"); // ? Output: false
print("A" != "a"); // ? Output: true
print("A" > "a"); // ? Output: false
print("A" < "a"); // ? Output: true
print("A" >= "a"); // ? Output: false
print("A" <= "a"); // ? Output: true
print("\n ");

print((5, "A") == (5, "A")); // ? Output: true
print((5, "A") == (5, "a")); // ? Output: false
print((5, "A") == (8, "A")); // ? Output: false
print(("A", 5) == ("A", 8)); // ? Output: false
print("\n ");

print((5, "A") > (8, "A")); // ? Output: false
print((5, "A") > (5, "A")); // ? Output: false
print((5, "A") > (5, "a")); // ? Output: false
print((8, "A") > (5, "a")); // ? Output: true

/* ----------------------------------------------------------------------------------- */

// * Ternary Conditional Operator * //
print("\n \n---------- Ternary Conditional Operator ---------- \n "); 

if myInt1 >= myInt2 { // ? Output: 15 >= -3
  print("\(myInt1) >= \(myInt2)");
} else {
  print("\(myInt1) < \(myInt2)");
}

if myInt1 < myInt2 { // ? Output: 15 < -3
  print("\(myInt1) >= \(myInt2)");
} else {
  print("\(myInt1) < \(myInt2)");
}

print( myBool1 ? "Answer is true" : "Answer is false"); // ? Output: Answer is true

/* ----------------------------------------------------------------------------------- */

// * Nil-Coalescing Operator * //
print("\n \n---------- Nil-Coalescing Operator ---------- \n "); 

print(myOptionals1 ?? "Failed to convert"); // ? Output: true
print(myOptionals1 != nil ? myOptionals1! : "Failed to convert"); // ? Output: true

myOptionals2 = nil;
print(myOptionals2 ?? "Failed to convert"); // ? Output: Failed to convert
print(myOptionals2 != nil ? myOptionals2! : "Failed to convert"); // ? Output: Failed to convert

myOptionals2 = false;
print(myOptionals2 ?? "Failed to convert"); // ? Output: false

myOptionals2 = Bool("true");
print(myOptionals2 ?? "Failed to convert"); // ? Output: true

// myOptionals2 = Bool(0); // ! error: cannot convert value of type 'Int' to expected argument type 'String'

myOptionals2 = Bool(" ");
print(myOptionals2 ?? "Failed to convert"); // ? Output: Failed to convert
print("\n ");

var optInt: Int?;
print(optInt ?? "Failed to convert"); // ? Output: Failed to convert 

optInt = Int("Eight");
print(optInt ?? "Failed to convert"); // ? Output: Failed to convert 

optInt = Int("8");
print(optInt ?? "Failed to convert"); // ? Output: 8 
print("\n ");

var score = Double("5.3");
print(score ?? "Failed to convert"); // ? Output: 5.3

score = Double("five point three");
print(score ?? "Failed to convert"); // ? Output: Failed to convert

score = nil;
print(score ?? "Failed to convert"); // ? Output: Failed to convert

var finalScore = score ?? 0.0;
print(finalScore); // ? Output: 0.0

score = 60.5;
finalScore = score ?? 0.0;
print(finalScore); // ? Output: 60.5
print("\n ");

var optString: String?;
print(optString ?? "Failed to convert"); // ? Output: Failed to convert

optString = String(8);
print(optString ?? "Failed to convert"); // ? Output: 8

optString = String(5.3);
print(optString ?? "Failed to convert"); // ? Output: 5.3

optString = String(optInt ?? 0);
print(optString ?? "Failed to convert"); // ? Output: 8

optInt = nil;
optString = String(optInt ?? 0);
print(optString ?? "Failed to convert"); // ? Output: 0

/* ----------------------------------------------------------------------------------- */

// * Closed Range Operator* //
print("\n \n---------- Closed Range Operator ---------- \n "); 

var closedRange = 0...3;

for number in closedRange {
  print(number, terminator: ", "); // ? Output: 0, 1, 2, 3,
}
print("");

// for number in 3...0 { // ! Fatal error: Range requires lowerBound <= upperBound
//   print(number);
// }

for number in myInt2...myInt1 {
  print(number, terminator: ", "); // ? Output: -3, -2, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15,
}
print("");

/* ----------------------------------------------------------------------------------- */

// * Half-Open Range Operator * //
print("\n \n---------- Half-Open Range Operator ---------- \n "); 

for number in 0..<3 {
  print(number, terminator: ", "); // ? Output: 0, 1, 2,
}
print("");

for number in myInt2..<myInt1 {
  print(number, terminator: ", "); // ? Output: -3, -2, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14,
}
print("");

/* ----------------------------------------------------------------------------------- */

// * One-Sided Ranges Operator * //
print("\n \n---------- One-Sided Range Operator ---------- \n "); 

let cars = ["Honda", "Toyota", "Suzuki", "Tesla", "BMW"];

for car in cars[1...] {
  print(car, terminator: ", "); // ? Output: Toyota, Suzuki, Tesla, BMW, 
}
print("");

for car in cars[...3] {
  print(car, terminator: ", "); // ? Output: Honda, Toyota, Suzuki, Tesla, 
}
print("");

for car in cars[..<3] {
  print(car, terminator: ", "); // ? Output: Honda, Toyota, Suzuki, 
}
print("\n ");

print(closedRange.contains(3)); // ? Output: true
print(closedRange.contains(4)); // ? Output: false
print(closedRange.contains(0)); // ? Output: true
print(closedRange.contains(-1)); // ? Output: false
print("\n ");

// closedRange = ...3; // ! error: cannot assign value of type 'PartialRangeThrough<Int>' to type 'ClosedRange<Int>'
let range = ...3;

print(type(of: closedRange));  // ? Output: ClosedRange<Int>
print(type(of: ..<3));  // ? Output: PartialRangeUpTo<Int>
print(type(of: 0..<3));  // ? Output: Range<Int>
print(type(of: range));  // ? Output: PartialRangeThrough<Int>
print("\n ");

print(range.contains(3)); // ? Output: true
print(range.contains(4)); // ? Output: false
print(range.contains(0)); // ? Output: true
print(range.contains(-1)); // ? Output: true

/* ----------------------------------------------------------------------------------- */

// * Logical NOT Operator * //
print("\n \n---------- Logical NOT Operator ---------- \n ");

var loginStatus = true;

if !loginStatus { // ? Output: Welcome
  print("Pleas login"); 
} else {
  print("Welcome");
}

loginStatus = false;

if !loginStatus { // ? Output: Pleas login
  print("Pleas login"); 
} else {
  print("Welcome");
}

/* ----------------------------------------------------------------------------------- */

// * Logical AND Operator * //
print("\n \n---------- Logical AND Operator ---------- \n ");

var username = "";

if loginStatus && username != "" { // ? Output: Pleas login
  print("Welcome \(username)");
} else {
  print("Pleas login"); 
}

username = "Test";

if loginStatus && username != "" { // ? Output: Pleas login
  print("Welcome \(username)");
} else {
  print("Pleas login"); 
}

loginStatus = true;

if loginStatus && username != "" { // ? Output: Welcome Test
  print("Welcome \(username)");
} else {
  print("Pleas login"); 
}

/* ----------------------------------------------------------------------------------- */

// * Logical OR Operator * //
print("\n \n---------- Logical OR Operator ---------- \n ");

var role = "";

if role == "user" || role == "admin" { // ? Output: You don't have permission
  print("Welcome \(role)"); 
} else {
  print("You don't have permission");
}

role = "user"
if role == "user" || role == "admin" { // ? Output: Welcome user
  print("Welcome \(role)"); 
} else {
  print("You don't have permission");
}

role = "admin"
if role == "user" || role == "admin" { // ? Output: Welcome admin
  print("Welcome \(role)"); 
} else {
  print("You don't have permission");
}

/* ----------------------------------------------------------------------------------- */

// * Combining Logical Operator & Explicit Parentheses * //
print("\n \n---------- Combining Logical Operator & Explicit Parentheses ---------- \n ");

if loginStatus && role == "user" || role == "admin" { // ? Output: Welcome admin
  print("Welcome \(role)"); 
} else {
  print("You don't have permission");
}

role = "user";

if loginStatus && (role == "user" || role == "admin") { // ? Output: Welcome user
  print("Welcome \(role)"); 
} else {
  print("You don't have permission");
}

role = "";

if loginStatus && (role == "user" || role == "admin") { // ? Output: You don't have permission
  print("Welcome \(role)"); 
} else {
  print("You don't have permission");
}

loginStatus = false;
role = "user";

if loginStatus && (role == "user" || role == "admin") { // ? Output: You don't have permission
  print("Welcome \(role)"); 
} else {
  print("You don't have permission");
}

role = "";
if loginStatus && (role == "user" || role == "admin") { // ? Output: You don't have permission
  print("Welcome \(role)"); 
} else {
  print("You don't have permission");
}

/* ----------------------------------------------------------------------------------- */