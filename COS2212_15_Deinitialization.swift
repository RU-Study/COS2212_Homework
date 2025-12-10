/*
  * COS2212 | Deinitialization
  * 6505000270 ศุภณัฐ แซ่เตีย
*/

/* ---------------------------------------------------------------------------- */

class Company {

  var name: String
  
  init(name: String) {
    self.name = name
  }
  
  deinit {
    print("บริษัท \(name) ปิดกิจการแล้ว")
  }
}

class Employees {
  var company: Company
  var name: (String, String)
  var salary: Int

  init(company: Company, name: (String, String), salary: Int) {
    self.company = company
    self.name = name
    self.salary = salary
  }

  deinit {
    print("\(name.0) \(name.1) ได้ออกจากบริษัท \(company.name) แล้ว")
  }

  func getAll() -> String {
    "คุณ \(name.0) \(name.1) เป็นพนักงานของบริษัท \(company.name)"
  }
}

var company: Company? = Company(name: "ABC")
var johnDoe: Employees? = Employees(company: company!, name: ("John", "Due"), salary: 15_000)

print(company!.name) // ? Output: ABC
print(johnDoe!.getAll()) // ? Output: คุณ John Due เป็นพนักงานของบริษัท ABC

company = nil
print(johnDoe!.getAll()) // ? Output: คุณ John Due เป็นพนักงานของบริษัท ABC

johnDoe = nil
/*
  ? Output:
    John Due ได้ออกจากบริษัท ABC แล้ว
    บริษัท ABC ปิดกิจการแล้ว
*/
print(johnDoe) // ? Output: nil

print("====================================================")

company = Company(name: "DEF")
johnDoe = Employees(company: company!, name:("John", "Due"), salary: 15_000)
var emmaJohnson: Employees? = Employees(company: company!, name: ("Emma", "Johnson"), salary: 35_000)

print(company!.name) // ? Output: DEF
print(johnDoe!.getAll()) // ? Output: คุณ John Due เป็นพนักงานของบริษัท DEF
print(emmaJohnson!.getAll()) // ? Output: คุณ Emma Johnson เป็นพนักงานของบริษัท DEF

johnDoe = nil // ? Output: John Due ได้ออกจากบริษัท DEF แล้ว
emmaJohnson = nil // ? Output: Emma Johnson ได้ออกจากบริษัท DEF แล

print(company!.name) // ? Output: DEF
company = nil // ? Output: บริษัท DEF ปิดกิจการแล้ว

/* ---------------------------------------------------------------------------- */

class Parson {
  var name: String;

  init(name: String) {
    self.name = name
  }

  deinit {
    print("RIP \(name)")
  }
}

class Employees: Parson {
  var salary: Int

  init(name: String, salary: Int) {
    self.salary = salary
    super.init(name: name)
  }

  deinit {
    print("\(super.name) ได้ออกจากงานแล้ว")
  }
}

var johnDoe: Parson? = Parson(name: "John Due")
var emmaJohnson: Employees? = Employees(name: "Emma Johnson", salary: 35_000)

print(johnDoe!.name) // ? Output: John Due
print(emmaJohnson!.name) // ? Output: Emma Johnson
print(emmaJohnson!.salary) // ? Output: 35000

johnDoe = nil // ? Output:  RIP John Due
emmaJohnson = nil
/*
  ? Output:
    Emma Johnson ได้ออกจากงานแล้ว
    RIP Emma Johnson
*/

/* ---------------------------------------------------------------------------- */