/*
  /* COS2212 | 16 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Collection Types */
*/

/* ----------------------------------------------------------------------------------- */

// * Creating an Empty Array * //
print("\n \n---------- Creating an Empty Array ---------- \n ")

var charArray: [Character] = []
print(charArray) // ? Output: []

charArray.append("B")
print(charArray) // ? Output: ["B"]
print(charArray[charArray.count - 1]) // ? Output: B

charArray = []
print(charArray) // ? Output: []

charArray = ["A"];
print(charArray) // ? Output: ["A"]

/* ----------------------------------------------------------------------------------- */

// * Creating an Array with a Default Value * //
print("\n \n---------- Creating an Array with a Default Value ---------- \n ")

var farm = Array(repeating: "Ant", count: 5)
print(farm) // ? Output: ["Ant", "Ant", "Ant", "Ant", "Ant"]

/* ----------------------------------------------------------------------------------- */

// * Creating an Array by Adding Two Arrays Together * //
print("\n \n---------- Creating an Array by Adding Two Arrays Together ---------- \n ")

var alphabet: [Character] = ["B"]
print(alphabet) // ? Output: ["B"]

alphabet += charArray
print(alphabet) // ? Output: ["B", "A"]

var enAlphabet = charArray + alphabet;
print(enAlphabet) // ? Output: ["A", "B", "A"]

// enAlphabet += farm // ! error: binary operator '+=' cannot be applied to operands of type '[Character]' and '[String]'
let anyArray: [Any] = enAlphabet + farm
print(anyArray) // ? Output: ["A", "B", "A", "Ant", "Ant", "Ant", "Ant", "Ant"]
print(type(of: anyArray)) // ? Output: Array<Any>

/* ----------------------------------------------------------------------------------- */

// * Creating an Array with an Array Literal * //
print("\n \n---------- Creating an Array with an Array Literal ---------- \n ")

var oddNumber = [1, 3, 5, 7, 9];
print(oddNumber) // ? Output: [1, 3, 5, 7, 9]

var evenNumber: [Double] = [2, 4, 6, 8]
print(evenNumber) // ? Output: [2.0, 4.0, 6.0, 8.0]

/* ----------------------------------------------------------------------------------- */

// * Accessing and Modifying an Array * //
print("\n \n---------- Accessing and Modifying an Array ---------- \n ")

print("มี item อยู่ทั้งหมด: \(anyArray.count)") // ? Output: มี item อยู่ทั้งหมด: 8

if oddNumber.isEmpty { // ? Output: Array ไม่ว่างเปล่า
  print("Array ว่างเปล่า")
} else {
  print("Array ไม่ว่างเปล่า")
}

farm = [];
print(farm.isEmpty ? "ไม่มีสัตว์ในฟาร์ม" : "มีสัตว์ในฟาร์ม") // ? Output: ไม่มีสัตว์ในฟาร์ม

farm.append("วัว")
print("มีสัตว์อยู่ในฟาร์มทั้งหมด \(farm.count) ชนิด") // ? Output: มีสัตว์อยู่ในฟาร์มทั้งหมด 1 ชนิด
print(farm) // ? Output: ["วัว"]

farm += ["ควาย", "หมา", "ปลา"];
print("มีสัตว์อยู่ในฟาร์มทั้งหมด \(farm.count) ชนิด") // ? Output: มีสัตว์อยู่ในฟาร์มทั้งหมด 4 ชนิด
print(farm) // ? Output: ["วัว", "ควาย", "หมา", "ปลา"]

var animal = farm[2];
print(animal) // ? Output: หมา

farm[2] = "อูฐ"
print(farm) // ? Output: ["วัว", "ควาย", "อูฐ", "ปลา"]
print(animal) // ? Output: หมา

farm[1...] = ["ผึ้ง"]
print(farm) // ? Output: ["วัว", "ผึ้ง"]

farm[0..<1] = ["ควาย", "หมา", "ปลา"]
print(farm) // ? Output: ["ควาย", "หมา", "ปลา", "ผึ้ง"]

farm.insert("วัว", at: 1);
print(farm) // ? Output: ["ควาย", "วัว", "หมา", "ปลา", "ผึ้ง"]

animal = farm.remove(at: 2);
print(farm) // ? Output: ["ควาย", "วัว", "ปลา", "ผึ้ง"]

animal = farm.removeLast();
print(farm) // ? Output: ["ควาย", "วัว", "ปลา"]

/* ----------------------------------------------------------------------------------- */

// * Iterating Over an Array * //
print("\n \n---------- Iterating Over an Array ---------- \n ")

for animal in farm {
  print(animal)

  /*
    ? Output:
    ควาย
    วัว
    ปลา
  */
}

for (index, value) in farm.enumerated() {
  print("สัตว์ชนิดที่ \(index + 1) คือ \(value)")

  /*
    ? Output:
    สัตว์ชนิดที่ 1 คือ ควาย
    สัตว์ชนิดที่ 2 คือ วัว
    สัตว์ชนิดที่ 3 คือ ปลา
*/
}

/* ----------------------------------------------------------------------------------- */

// * Creating and Initializing an Empty Set * //
print("\n \n---------- Creating and Initializing an Empty Set ---------- \n ")

var intSet = Set<Int>();
print(type(of: intSet)) // ? Output: Set<Int>
print(intSet) // ? Output: []

intSet.insert(10)
print(intSet) // ? Output: [10]

intSet.insert(10)
print(intSet) // ? Output: [10]
print(intSet.count) // ? Output: 1

intSet.insert(11)
print(intSet) // ? Output: [11, 10]

intSet = []
print(intSet) // ? Output: []

/* ----------------------------------------------------------------------------------- */

// * Creating a Set with an Array Literal * //
print("\n \n---------- Creating a Set with an Array Literal ---------- \n ")

var garden: Set = ["มะลิ"];
print(type(of: garden)) // ? Output: Set<String>
print(garden) // ? Output: ["มะลิ"]

/* ----------------------------------------------------------------------------------- */

// * Accessing and Modifying a Set * //
print("\n \n---------- Accessing and Modifying a Set ---------- \n ")

if garden.isEmpty { // ? Output: ในสวนมีดอกไม้อยู่ทั้งหมด 1 รายการ
  print("ไม่มีดอกไม้อยู่ในสวน")
} else {
  print("ในสวนมีดอกไม้อยู่ทั้งหมด", garden.count, "รายการ") 
}

garden.insert("กล้วยไม้")
print(garden) // ? Output: ["มะลิ", "กล้วยไม้"]

if let flower = garden.remove("มะลิ") { // ? Output: นำดอก "มะลิ" ออกจากรายการแล้ว
  print("นำดอก \"\(flower)\" ออกจากรายการแล้ว")
} else {
  print("ไม่มีดอกไม้ดังกล่าวในรายการ")
}

print(garden) // ? Output: ["กล้วยไม้"]

if let flower = garden.remove("มะลิ") { // ? Output: ไม่มีดอกไม้ดังกล่าวในรายการ
  print("นำดอก \"\(flower)\" ออกจากรายการแล้ว")
} else {
  print("ไม่มีดอกไม้ดังกล่าวในรายการ")
}

if garden.contains("มะลิ") { // ? Output: ไม่มีดอกไม้ดังกล่าวในรายการ
  print("มีดอกไม้ดังกล่าวในรายการ")
} else {
  print("ไม่มีดอกไม้ดังกล่าวในรายการ")
}

if garden.contains("กล้วยไม้") { // ? Output: มีดอกไม้ดังกล่าวในรายการ
  print("มีดอกไม้ดังกล่าวในรายการ")
} else {
  print("ไม่มีดอกไม้ดังกล่าวในรายการ")
}

if let flower = garden.remove("กล้วยไม้") { // ? Output: นำดอก "กล้วยไม้" ออกจากรายการแล้ว
  print("นำดอก \"\(flower)\" ออกจากรายการแล้ว")
} else {
  print("ไม่มีดอกไม้ดังกล่าวในรายการ")
}

if garden.isEmpty { // ? Output: ไม่มีดอกไม้อยู่ในสวน
  print("ไม่มีดอกไม้อยู่ในสวน")
} else {
  print("ในสวนมีดอกไม้อยู่ทั้งหมด", garden.count, "รายการ") 
}

/* ----------------------------------------------------------------------------------- */

// * Iterating Over a Set * //
print("\n \n---------- Iterating Over a Set ---------- \n ")

garden = ["กล้วยไม้", "มะลิ", "กุหลาบ"];

for flower in garden {
  print(flower)
  
  /*
    ? Output:
    มะลิ
    กุหลาบ
    กล้วยไม้
  */
}
print("\n ")

var sortGarden = garden.sorted()
print(type(of: garden)) // ? Output: Set<String>
print(type(of: sortGarden)) // ? Output: Array<String>
print("\n ")

for flower in sortGarden {
  print(flower)

  /*
    ? Output:
    กล้วยไม้
    กุหลาบ
    มะลิ
  */
}

/* ----------------------------------------------------------------------------------- */

// * Fundamental Set Operations * //
print("\n \n---------- Fundamental Set Operations ---------- \n ")

var favFlower: Set = ["กล้วยไม้", "ทานตะวัน", "มะลิ"]

print(garden.union(favFlower)) // ? Output: ["มะลิ", "กล้วยไม้", "ทานตะวัน", "กุหลาบ"]
print("\n ")

print(garden.intersection(favFlower)) // ? Output: ["มะลิ", "กล้วยไม้"]
print("\n ")

print(garden.subtracting(favFlower)) // ? Output: ["กุหลาบ"]
print(favFlower.subtracting(garden)) // ? Output: ["ทานตะวัน"]
print("\n ")

print(garden.symmetricDifference(favFlower)) // ? Output: ["ทานตะวัน", "กุหลาบ"]
print(favFlower.symmetricDifference(garden)) // ? Output: ["กุหลาบ", "ทานตะวัน"]

/* ----------------------------------------------------------------------------------- */

// * Set Membership and Equality * //
print("\n \n---------- Set Membership and Equality ---------- \n ")

print(garden.isDisjoint(with: favFlower)) // ? Output: false
print("\n ")

favFlower.remove("ทานตะวัน");

print(garden.isSubset(of: favFlower)) // ? Output: false
print(favFlower.isSubset(of: garden)) // ? Output: true
print("\n ")

print(garden.isSuperset(of: favFlower)) // ? Output: true
print(favFlower.isSuperset(of: garden)) // ? Output: false
print("\n ")

favFlower = ["ทานตะวัน"];
print(favFlower.isDisjoint(with: garden)) // ? Output: true

/* ----------------------------------------------------------------------------------- */

// * Creating an Empty Dictionary * //
print("\n \n---------- Creating an Empty Dictionary ---------- \n ")

var myDictionary: [Character: String] = [:];
print(myDictionary) // ? Output: [:]

myDictionary["A"] = "Apple";
print(myDictionary) // ? Output: ["A": "Apple"]

myDictionary = [:]
print(myDictionary) // ? Output: [:]

/* ----------------------------------------------------------------------------------- */

// * Creating a Dictionary with a Dictionary Literal * //
print("\n \n---------- Creating a Dictionary with a Dictionary Literal ---------- \n ")

var students = [
  1000: ("ขยัน", 4),
  1001: ("ใจดี", 3.48),
  1002: ("สุขสันต์", 2.85)
];

print(type(of: students)) // ? Output: Dictionary<Int, (String, Double)>
print(students) // ? Output: [1001: ("ใจดี", 3), 1002: ("สุขสันต์", 2), 1000: ("ขยัน", 4)]

/* ----------------------------------------------------------------------------------- */

// * Accessing and Modifying a Dictionary * //
print("\n \n---------- Accessing and Modifying a Dictionary ---------- \n ")

if students.isEmpty { // ? Output: มีนักเรียนอยู่ทั้งหมด 3 คน
  print("ไม่มีนักเรียน")
} else {
  print("มีนักเรียนอยู่ทั้งหมด \(students.count) คน") 
}

// เพิ่มข้อมูล
students[1003] = ("มีสุข", 1.3)
print(students) // ? Output: [1003: ("มีสุข", 1.3), 1002: ("สุขสันต์", 2.85), 1000: ("ขยัน", 4.0), 1001: ("ใจดี", 3.48)]
print("\n ")

// อัปเดตข้อมูล
students[1002] = ("สุขสันต์", 2.5)
print(students) // ? Output: [1000: ("ขยัน", 4.0), 1002: ("สุขสันต์", 2.5), 1003: ("มีสุข", 1.3), 1001: ("ใจดี", 3.48)]
print("\n ")

if let student = students.updateValue(("สุขใจ", 2.5), forKey: 1002) { // ? Output: ("สุขสันต์", 2.5)
  print(student)
} else {
  print("ไม่พบข้อมูล")
}

if let student = students.updateValue(("สุขใจ", 2), forKey: 5002) { // ? Output: ไม่พบข้อมูล
  print(student)
} else {
  print("ไม่พบข้อมูล")
}

print(students) // ? Output: [1000: ("ขยัน", 4.0), 5002: ("สุขใจ", 2.0), 1001: ("ใจดี", 3.48), 1003: ("มีสุข", 1.3), 1002: ("สุขใจ", 2.5)]
print("\n ")

// อ่านข้อมูล
if let student = students[1002] { // ? Output: ("สุขใจ", 2.5)
  print(student) 
} else {
  print("ไม่พบข้อมูล")
}

if let student = students[5001] { // ? Output: ไม่พบข้อมูล
  print(student)
} else {
  print("ไม่พบข้อมูล")
}

print(students) // ? Output: [1002: ("สุขใจ", 2.5), 1001: ("ใจดี", 3.48), 1003: ("มีสุข", 1.3), 1000: ("ขยัน", 4.0), 5002: ("สุขใจ", 2.0)]
print("\n ")

// ลบข้อมูล
students[5002] = nil;
print(students) // ? Output: [1002: ("สุขใจ", 2.5), 1001: ("ใจดี", 3.48), 1000: ("ขยัน", 4.0), 1003: ("มีสุข", 1.3)]
print("\n ")

if let student = students.removeValue(forKey: 1003) { // ? Output: ("มีสุข", 1.3)
  print(student)
} else {
  print("ไม่พบข้อมูล")
}
print(students) // ? Output: [1002: ("สุขใจ", 2.5), 1001: ("ใจดี", 3.48), 1000: ("ขยัน", 4.0)]
print("\n ")

if let student = students.removeValue(forKey: 5003) { // ? Output: ไม่พบข้อมูล
  print(student)
} else {
  print("ไม่พบข้อมูล")
}
print(students) // ? Output: [1002: ("สุขใจ", 2.5), 1001: ("ใจดี", 3.48), 1000: ("ขยัน", 4.0)]

/* ----------------------------------------------------------------------------------- */

// * Iterating Over a Dictionary * //
print("\n \n---------- Iterating Over a Dictionary ---------- \n ")

for (id, data) in students {
  print("เลขประจำตัว: \(id) | ชื่อ: \(data.0) | เกรดเฉลี่ย: \(data.1)")

  /*
    ? Output:
    เลขประจำตัว: 1002 | ชื่อ: สุขใจ | เกรดเฉลี่ย: 2.5
    เลขประจำตัว: 1000 | ชื่อ: ขยัน | เกรดเฉลี่ย: 4.0
    เลขประจำตัว: 1001 | ชื่อ: ใจดี | เกรดเฉลี่ย: 3.48
  */
}
print("\n \n--------------------\n ")

for id in students.keys {
  print("เลขประจำตัว: \(id)")

  /*
    ? Output:
    เลขประจำตัว: 1002
    เลขประจำตัว: 1000
    เลขประจำตัว: 1001
  */
}
print("\n \n--------------------\n ")

let studentIds = [Int](students.keys).sorted()
print(studentIds) // ? Output: [1000, 1001, 1002]
print("\n \n--------------------\n ")

for id in studentIds {

  guard let student = students[id] else {
    fatalError("ไม่พบข้อมูล")
  }

  print("เลขประจำตัว: \(id) | ชื่อ: \(student.0) | เกรดเฉลี่ย: \(student.1)")

  /*
    ? Output:
    เลขประจำตัว: 1000 | ชื่อ: ขยัน | เกรดเฉลี่ย: 4.0
    เลขประจำตัว: 1001 | ชื่อ: ใจดี | เกรดเฉลี่ย: 3.48
    เลขประจำตัว: 1002 | ชื่อ: สุขใจ | เกรดเฉลี่ย: 2.5
  */
}

/* ----------------------------------------------------------------------------------- */