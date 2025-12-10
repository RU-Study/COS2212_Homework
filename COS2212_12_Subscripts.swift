/*
  /* COS2212 | 30 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Subscripts */
*/

/* ---------------------------------------------------------------------------- */

import Foundation

// * Subscript Options * //
print("\n \n---------- Subscript Options ---------- \n ")

struct Text {
  var text: String
  subscript(index: Int) -> String? {
    get {
      return index >= 0 && index < text.count ? String(text[text.index(text.startIndex, offsetBy: index)]) : nil
    }
    set {
      if let newValue = newValue, index >= 0 && index <= text.count {
        text.insert(contentsOf: newValue, at: text.index(text.startIndex, offsetBy: index));
      }
    }
  }
}

var hello = Text(text: "Hello")
print(hello.text) // ? Output: Hello
print(hello[0]!) // ? Output: H
print(hello[1]!) // ? Output: e
print(hello[2]!) // ? Output: l
print(hello[3]!) // ? Output: l
print(hello[4]!) // ? Output: o

hello[5] = " World"
print(hello.text) // ? Output: Hello World

/* ---------------------------------------------------------------------------- */

// * Type Subscripts * //
print("\n \n---------- Type Subscripts ---------- \n ")

class Cat {
  static var color = "orange"
  static var gender = "male"

  static subscript(index: Int) -> String? {
    get {
      var value: String?
      
      switch index {
        case 0: value = Cat.color
        case 1: value = Cat.gender
        default: value = nil
      }

      return value
    }
    set {
      switch index {
        case 0: Cat.color = newValue!
        case 1: Cat.gender = newValue!
        default: print("ไม่พบข้อมูลในตำแหน่ง \(index)")
      }
    }
  }


}

print(Cat[0]!) // ? Output: orange
print(Cat[1]!) // ? Output: male
print(Cat[2]) // ? Output: nil

Cat[0] = "black"
Cat[1] = "female"
Cat[2] = "black" // ? Output: ไม่พบข้อมูลในตำแหน่ง 2

print(Cat[0]!) // ? Output: black
print(Cat[1]!) // ? Output: female
print(Cat[2]) // ? Output: nil

struct Circle {
  var radius: Double
  var area: Double {
    get {
      return Double.pi * (radius * radius)
    }
    set {
      radius = sqrt(newValue / Double.pi)
    }
  }

  subscript(index: Int) -> Double {
    get {
      return radius
    }

    set {
      radius = newValue
    }
  }

  subscript(index: Double) -> Double {
    get {
      return area
    }

    set {
      area = newValue
    }
  }
}

var myCircle = Circle(radius: 3)
print(myCircle[0]) // ? Output: 3.0
print(myCircle[0.0]) // ? Output: 28.274333882308138

myCircle[1] = 6
print(myCircle[0]) // ? Output: 6.0
print(myCircle[0.0]) // ? Output: 113.09733552923255

myCircle[1.0] = 28.274333882308138
print(myCircle[0]) // ? Output: 3.0
print(myCircle[0.0]) // ? Output: 28.274333882308138

/* ---------------------------------------------------------------------------- */