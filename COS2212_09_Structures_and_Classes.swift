/*
  /* COS2212 | 30 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Structures and Classes */
*/

/* ----------------------------------------------------------------------------------- */

// * Definition Syntax * //
print("\n \n---------- Definition Syntax ---------- \n ")

struct Color {
  var red = 0
  var green = 0
  var blue = 0
}

class Shirt {
  var color = Color()
  var size = ""
}

/* ----------------------------------------------------------------------------------- */

// * Structure and Class Instances * //
print("\n \n---------- Structure and Class Instances ---------- \n ")

let myColor = Color()
let myShirt = Shirt()

print(type(of: myColor)) // ? Output: Color
print(myColor) // ? Output: Color(red: 0, green: 0, blue: 0)

print(type(of: myShirt)) // ? Output: Shirt
print(myShirt) // ? Output: main.Shirt

/* ----------------------------------------------------------------------------------- */

// * Accessing Properties * //
print("\n \n---------- Accessing Properties ---------- \n ")

print(myColor.red) // ? Output: 0
print(myColor.green) // ? Output: 0
print(myColor.blue) // ? Output: 0
print("\n ")

print(myShirt.color) // ? Output: Color(red: 0, green: 0, blue: 0)
print(myShirt.size) // ? Output: L
print(myShirt.color.red) // ? Output: 0
print(myShirt.color.green) // ? Output: 0
print(myShirt.color.blue) // ? Output: 0

/* ----------------------------------------------------------------------------------- */

// * Memberwise Initializers for Structure Types * //
print("\n \n---------- Memberwise Initializers for Structure Types ---------- \n ")

let blueColor = Color(red: 0, green: 0, blue: 256)

print("R: \(blueColor.red)") // ? Output: R: 0
print("G: \(blueColor.green)") // ? Output: G: 0
print("B: \(blueColor.blue)") // ? Output: B: 256

/* ----------------------------------------------------------------------------------- */

// * Structures and Enumerations Are Value Types * //
print("\n \n---------- Structures and Enumerations Are Value Types ---------- \n ")

var navyColor = blueColor
print(blueColor) // ? Output: Color(red: 0, green: 0, blue: 256)
print(navyColor) // ? Output: Color(red: 0, green: 0, blue: 256)

navyColor.blue = 80
print(blueColor) // ? Output: Color(red: 0, green: 0, blue: 256)
print(navyColor) // ? Output: Color(red: 0, green: 0, blue: 80)
print("\n ")


enum Days {
  case sun, mon, tue, wed, thu, fir, sat
}

var nextDay = Days.sun
let currentDay = nextDay

print("nextDay: \(nextDay)") // ? Output: nextDay: sun
print("currentDay: \(currentDay)") // ? Output: currentDay: sun

nextDay = .mon
print("nextDay: \(nextDay)") // ? Output: nextDay: mon
print("currentDay: \(currentDay)") // ? Output: currentDay: sun

/* ----------------------------------------------------------------------------------- */

// * Classes Are Reference Types * //
print("\n \n---------- Classes Are Reference Types ---------- \n ")

let navyShirt = Shirt()

navyShirt.color = navyColor
navyShirt.size = "XXL"

print("Shirt Color: \(navyShirt.color)") // ? Output: Shirt Color: Color(red: 0, green: 0, blue: 80)
print("Shirt size: \(navyShirt.size)") // ? Output: Shirt size: XXL
print("\n ")

let newShirt = navyShirt

print("New Shirt Color: \(newShirt.color)") // ? Output: New Shirt Color: Color(red: 0, green: 0, blue: 80)
print("New Shirt size: \(newShirt.size)") // ? Output: New Shirt size: XXL
print("\n ")

navyShirt.size = "XL"

print("Shirt Color: \(navyShirt.color)") // ? Output: Shirt Color: Color(red: 0, green: 0, blue: 80)
print("Shirt size: \(navyShirt.size)") // ? Output: Shirt size: XL
print("\n ")

print("New Shirt Color: \(newShirt.color)") // ? Output: New Shirt Color: Color(red: 0, green: 0, blue: 80)
print("New Shirt size: \(newShirt.size)") // ? Output: New Shirt size: XL

/* ----------------------------------------------------------------------------------- */

// * Identity Operators * //
print("\n \n---------- Identity Operators ---------- \n ")

if navyShirt === newShirt { // ? Output: ชี้ไปยังตำแหน่งเดียวกัน
  print("ชี้ไปยังตำแหน่งเดียวกัน") 
} else {
  print("ชี้ไปยังคนละตำแหน่ง") 
}

if navyShirt === myShirt { // ? Output: ชี้ไปยังคนละตำแหน่ง
  print("ชี้ไปยังตำแหน่งเดียวกัน") 
} else {
  print("ชี้ไปยังคนละตำแหน่ง") 
}

/* ----------------------------------------------------------------------------------- */