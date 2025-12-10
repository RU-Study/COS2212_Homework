/*
  /* COS2212 | 30 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Methods */
*/

/* ----------------------------------------------------------------------------------- */

// * Instance Methods * //
print("\n \n---------- Instance Methods ---------- \n ")

class Position {
  var x = 0
  var y = 0

  func moveTo() -> (Int, Int) {
    let temp = (x: x, y: y)

    x = 1
    y = 1

    return temp
  }

  func moveTo(x newPosX: Int, y newPosY: Int) -> (Int, Int) {
    let temp = (x: x, y: y)

    x = newPosX
    y = newPosY

    return temp
  }

  func moveTo(pos: Position) -> (Int, Int) {
    let temp = (x: x, y: y)

    x = pos.x
    y = pos.y

    return temp
  }
}

let startPos = Position(), currentPos = Position()

print(startPos.moveTo()) // ? Output: (0, 0)
print(startPos.moveTo(x: 5, y: 10)) // ? Output: (1, 1)
print(startPos.moveTo(pos: currentPos)) // ? Output: (5, 10)
print("(\(startPos.x), \(startPos.y))") // ? Output: (0, 0)

/* ----------------------------------------------------------------------------------- */

// * The self Property * //
print("\n \n---------- The self Property ---------- \n ")

class PositionSelf {
  var x = 0
  var y = 0

  func moveTo() -> (Int, Int) {
    let temp = (x: x, y: y)

    x = 1
    y = 1

    return temp
  }

  func moveTo(x: Int, y: Int) -> (Int, Int) {
    let temp = (x: self.x, y: self.y)

    self.x = x
    self.y = y

    return temp
  }

  func moveTo(pos: PositionSelf) -> (Int, Int) {
    let temp = (x: x, y: y)

    self.x = pos.x
    self.y = pos.y

    return temp
  }
}

let endPos = PositionSelf(), centerPos = PositionSelf()

print(endPos.moveTo()) // ? Output: (0, 0)
print(endPos.moveTo(x: 7, y: 3)) // ? Output: (1, 1)
print(endPos.moveTo(pos: centerPos)) // ? Output: (7, 3)
print("(\(endPos.x), \(endPos.y))") // ? Output: (0, 0)

/* ----------------------------------------------------------------------------------- */

// * Modifying Value Types from Within Instance Methods * //
print("\n \n---------- Modifying Value Types from Within Instance Methods ---------- \n ")

struct Station {
  var name =  ""
  
  mutating func setStation(name newStation: String) {
    name = newStation
  }
}

var currentStation = Station(name: "Phetchaburi")
print(currentStation.name) // ? Output: Phetchaburi

currentStation.setStation(name: "Phra Ram 9")
print(currentStation.name) // ? Output: Phra Ram 9

/* ----------------------------------------------------------------------------------- */

// * Assigning to self Within a Mutating Method * //
print("\n \n---------- Assigning to self Within a Mutating Method ---------- \n ")

struct StationSelf {
  var name =  ""
  
  mutating func setStation(name: String) {
    self.name = name
  }

  mutating func setStation(station: StationSelf) {
    self = station
  }
}

var curStation = StationSelf(name: "Phra Ram 9")
print(curStation.name) // ? Output: Phra Ram 9

curStation.setStation(name: "Phetchaburi")
print(curStation.name) // ? Output: Phetchaburi

let sukhumvit = StationSelf(name: "Sukhumvit")
curStation.setStation(station: sukhumvit)
print(curStation.name) // ? Output: Sukhumvit
print("\n ")

enum Lamp {
  case on, off

  mutating func switchStatus() {
    switch self {
      case .on: self = .off
      case .off: self = .on
    }
  }

  func getStatus() -> String {
    let status = switch self {
      case .on: "ไฟเปิดอยู่่"
      case .off: "ไฟปิดอยู่่"
    }

    return status
  }
}

var lamp = Lamp.off
print(lamp.getStatus()) // ? Output: ไฟปิดอยู่่

lamp.switchStatus();
print(lamp.getStatus()) // ? Output: ไฟเปิดอยู่่

/* ----------------------------------------------------------------------------------- */

// * Type Methods * //
print("\n \n---------- Type Methods ---------- \n ")

// class Hamburger {
//   static var price = 0.0;
  
//   func setPrice(_ price: Double) {
//     self.price = price; // ! error: static member 'price' cannot be used on instance of type 'Hamburger'
//   }
// }

// Product.setPrice(59.99) // ! error: instance member 'setPrice' cannot be used on type 'Hamburger'; did you mean to use a value of this type instead?

class Hamburger {
  static var price = 0.0;
  
  class func setPrice(_ price: Double) {
    self.price = price;
  }
}

print(Hamburger.price) // ? OutPut: 0.0
Hamburger.setPrice(69.5)
print(Hamburger.price) // ? OutPut: 65.5
print("\n ")


struct Pizza {
  static var price = 0.0;
  
  static func setPrice(_ price: Double) {
    self.price = price;
  }
}

print(Pizza.price) // ? OutPut: 0.0
Pizza.setPrice(299.75)
print(Pizza.price) // ? OutPut: 299.75
print("\n ")

/* ----------------------------------------------------------------------------------- */