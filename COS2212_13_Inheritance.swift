/*
  /* COS2212 | 13 Aug 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Inheritance */
*/

/* ---------------------------------------------------------------------------- */

// * Defining a Base Class * //
print("\n \n---------- Defining a Base Class ---------- \n ")

class Animal {
  var type = "";
  var weight = 1;

  var data: (String, Int) {
    return (type, weight)
  }

  func setType(animalType: String) {
    type = animalType
  }
}

let animal = Animal()
print(animal.type) // ? Output:  
print(animal.weight) // ? Output: 1

animal.weight = 5
animal.setType(animalType: "สัตว์น้ำ")
print(animal.type) // ? Output: สัตว์น้ำ
print(animal.weight) // ? Output: 5

let animalData = animal.data
print(animalData.0) // ? Output: สัตว์น้ำ
print(animalData.1) // ? Output: 5

/* ---------------------------------------------------------------------------- */

// * Sub classing * //
print("\n \n---------- Sub classing ---------- \n ")

class Dog: Animal {
  var breed = ""
}

let dog = Dog()
print(dog.type) // ? Output:  
print(dog.weight) // ? Output: 1
print(dog.breed) // ? Output:  

dog.type = "บก"
dog.weight = 10
dog.breed = "บางแก้ว"

print(dog.type) // ? Output: บก 
print(dog.weight) // ? Output: 10 
print(dog.breed) // ? Output: บางแก้ว 

dog.setType(animalType: "สัตว์เลี้ยง")
print(dog.type) // ? Output: สัตว์เลี้ยง

let dogData = dog.data;
print(dogData.0) // ? Output: สัตว์เลี้ยง
print(dogData.1) // ? Output: 10

/* ---------------------------------------------------------------------------- */

// * Overriding Methods * //
print("\n \n---------- Overriding Methods ---------- \n ")

class Cat: Animal {
  var color = ""
  
  override func setType(animalType: String) {
    if animalType == "สัตว์บก" || animalType == "บก" {
      type = animalType
    }
  }
}

let cat = Cat()
cat.color = "ส้ม"
cat.setType(animalType: "สัตว์บก")

print(cat.type) // ? Output: สัตว์บก
print(cat.color) // ? Output: ส้ม

cat.setType(animalType: "สัตว์น้ำ")
print(cat.type) // ? Output: สัตว์บก

cat.setType(animalType: "บก")
print(cat.type) // ? Output: บก

/* ---------------------------------------------------------------------------- */

// * Overriding Properties * //
print("\n \n---------- Overriding Properties ---------- \n ")

class Fish: Animal {
  override var weight: Int {
    willSet {
      if newValue > 0 && newValue < 50 {
        print("น้ำหนักใหม่คือ \(newValue)")
      } else {
        print("น้ำหนักต้องมากกว่า 0 และน้อยกว่า 50")
      }
    }
    didSet {
      if weight == 0 || weight >= 50 {
        weight = oldValue
      }
    }
  }

  override var data: (String, Int) {
    get {
      return (type, weight)
    }
    set {
      type = newValue.0
      weight = newValue.1
    }
  }
}

let myFish = Fish()
print(myFish.type) // ? Output: 
print(myFish.weight) // ? Output: 1

myFish.type = "น้ำ"
myFish.weight = 3 // ? Output: น้ำหนักใหม่คือ 3

print(myFish.type) // ? Output: น้ำ
print(myFish.weight) // ? Output: 3

myFish.weight = 50 // ? Output: น้ำหนักต้องมากกว่า 0 และน้อยกว่า 50 น้ำหนักใหม่คือ 3
print(myFish.weight) // ? Output: 3

var fishData = myFish.data
print(fishData.0) // ? Output: น้ำ
print(fishData.1) // ? Output: 3

myFish.data = ("สัตว์น้ำ", 20) // ? Output: น้ำหนักใหม่คือ 20
fishData = myFish.data
print(fishData.0) // ? Output: สัตว์น้ำ
print(fishData.1) // ? Output: 20


// class BlackChinTilapia: Fish {
//   override var data: (String, Int) { // ! error: cannot override mutable property with read-only property 'data'
//     return (type, weight)
//   } 
// }

/* ---------------------------------------------------------------------------- */

// * Preventing Overrides * //
print("\n \n---------- Preventing Overrides ---------- \n ")

class Color {
  var name = "";
  
  final func getName() -> String {
    return name
  }
}

var color = Color()
color.name = "Red"
print(color.getName()) // ? Output: Red

// class HotColor: Color {
//   override func getName() -> String { // ! error: instance method overrides a 'final' instance method
//     return name
//   }
// }

/* ---------------------------------------------------------------------------- */

/* 
  Todo: Edit
*/

/* ---------------------------------------------------------------------------- */

class Color {
  final var name = "" {
    willSet {
      print("ชื่อสีใหม่คือ \(newValue)")
    }
    didSet {
      print("ชื่อสีเดิมคือ \(oldValue)")
    }
  }

  final var getName: String {
    return name
  }
    
  final func setName(color: String) {
    name = color
  }
}

var color = Color()
color.name = "Red" // ? Output: ชื่อสีใหม่คือ Red ชื่อสีเดิมคือ 
print(color.name) // ? Output: Red

color.setName(color: "Blue") // ? Output: ชื่อสีใหม่คือ Blue ชื่อสีเดิมคือ Red
print(color.getName) // ? Output: Blue


class HotColor: Color {
  override var name: String { // ! error: property overrides a 'final' property
    willSet {
      print("ชื่อสีใหม่คือ \(newValue)")
    }
    didSet {
      print("ชื่อสีเดิมคือ \(oldValue)")
    }
  }

  override var getName: String { // ! error: property overrides a 'final' property
    return name
  }
    
  override func setName(color: String) { // ! error: instance method overrides a 'final' instance method
    name = color
  }
}

/* ---------------------------------------------------------------------------- */

final class Color {
  var name = "" {
    willSet {
      print("ชื่อสีใหม่คือ \(newValue)")
    }
    didSet {
      print("ชื่อสีเดิมคือ \(oldValue)")
    }
  }

  var getName: String {
    return name
  }
    
  func setName(color: String) {
    name = color
  }
}

class HotColor: Color {
  override var name: String { // ! error: property overrides a 'final' property
    willSet {
      print("ชื่อสีใหม่คือ \(newValue)")
    }
    didSet {
      print("ชื่อสีเดิมคือ \(oldValue)")
    }
  }

  override var getName: String { // ! error: property overrides a 'final' property
    return name
  }
    
  override func setName(color: String) { // ! error: instance method overrides a 'final' instance method
    name = color
  }
}

/* ---------------------------------------------------------------------------- */