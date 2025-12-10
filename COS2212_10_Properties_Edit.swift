/*
  /* COS2212 | 30 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Properties */
*/

/* ---------------------------------------------------------------------------- */
// * Computed Properties * //

var size: Int {
  get { return self } // ! error: cannot find ‘self’ in scope;
  set {
    if newValue >= 5 {
      self = newValue // ! error: cannot find ‘self’ in scope;
    } else {
      print("ค่าต้องมากกว่า 5")
    }
  }
}
 
var size: Int {
  get { return size } // ! warning: attempting to access 'size' within its own getter
  set {
    if newValue >= 5 {
      size = newValue // ! warning: attempting to modify 'size' within its own setter
    } else {
      print("ค่าต้องมากกว่า 5")
    }
  }
}

size = 5 // ! error : Stack dump


func setSize(newSize: Int) {
  var size: Int{
    get { return self } // ! error: cannot find ‘self’ in scope;
    set {
      if newValue >= 5 {
        self = newValue // ! error: cannot find ‘self’ in scope;
      } else {
        print("ค่าต้องมากกว่า 5")
      }
    }
  }
}

func newSize() {
  var size: Int {
    get { return size }  // ! warning: attempting to access 'size' within its own getter
    set {
      if newValue >= 5 {
        size = newValue // ! warning: attempting to modify 'size' within its own setter
      } else {
        print("ค่าต้องมากกว่า 5")
      }
    }
  }
  
  size = 5 // ! error : Stack dump
}

newSize()

/* ---------------------------------------------------------------------------- */
// * Property Observers * //

// var size: Int { // ! error: non-member observing properties require an initializer
//   willSet {
//     print("ค่าใหม่คือ \(newValue)")
//   }
//   didSet {
//     print("ค่าเดิมคือ \(oldValue)")
//   }
// }

var size = 3 {
  willSet {
    print("ค่าใหม่คือ \(newValue)")
  }
  didSet {
    print("ค่าเดิมคือ \(oldValue)")
  }
}

print(size) // ? Output: 3

size = 5 // ? Output: ค่าใหม่คือ 5 ค่าเดิมคือ 3
print(size) // ? Output: 5



func setSize(newSize: Int) -> Int {
  var size = newSize {
    willSet {
      print("ค่าใหม่คือ \(newValue)")
    }
    didSet {
      print("ค่าเดิมคือ \(oldValue)")
    }
  }
  
  size = newSize * 5
  return size
}

print(setSize(newSize: 8)) // ? Output: 40

/* ---------------------------------------------------------------------------- */
