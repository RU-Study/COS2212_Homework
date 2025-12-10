/*
  /* COS2212 | 23 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Closures */
*/

/* ----------------------------------------------------------------------------------- */

let arrayInt = [5, 7, 5, 3, 1, 10]

func printArrayInt(function data: @autoclosure () -> [Int]) {
  for number in data() {
    print(number, terminator: ", ")
  }

  print("") 
}

printArrayInt(function: arrayInt.sorted(by: > )) // ? Output: 10, 7, 5, 5, 3, 1, 
printArrayInt(function: arrayInt.sorted(by: < )) // ? Output: 1, 3, 5, 5, 7, 10, 


var printHandlers: [() -> [Int]] = []

func printArrayIntWithEscaping(function data: @escaping @autoclosure () -> [Int]) {
  printHandlers.append(data)
}

printArrayIntWithEscaping(function: arrayInt.sorted(by: < )) 
printArrayIntWithEscaping(function: arrayInt.sorted(by: > )) 
printArrayIntWithEscaping(function: [80, 35, 77, 32, 34]) 

for function in printHandlers {
  for number in function() {
    print(number, terminator: ", ")
  }

  print("") 
}

/* 
  ? Output:
  1, 3, 5, 5, 7, 10, 
  10, 7, 5, 5, 3, 1,
  80, 35, 77, 32, 34, 
*/


/* ----------------------------------------------------------------------------------- */

var name = ["สมชาย", "สมหมาย"]

func sayHello(name: @autoclosure () -> String) {
  print("สวัสดี \(name())") 
}

sayHello(name: name.remove(at: 0)); // ? Output: สวัสดี สมชาย
sayHello(name: name.remove(at: 0)); // ? Output: สวัสดี สมหมาย
sayHello(name: "สมพร"); // ? Output: สวัสดี สมพร

/* ----------------------------------------------------------------------------------- */