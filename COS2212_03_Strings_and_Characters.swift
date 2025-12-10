/*
  /* COS2212 | 9 July 2024 */
  /* 6505000270 ศุภณัฐ แซ่เตีย */
  /* Strings and Characters */
*/

/* ----------------------------------------------------------------------------------- */

// * String Literals * //
print("\n \n---------- String Literals ---------- \n "); 

var text = "Test String Literals";

print(text); // ? Output: Test String Literals

/* ----------------------------------------------------------------------------------- */

// * Multiline String Literals * //
print("\n \n---------- Multiline String Literals ---------- \n ");

var multiLine = """
Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
Praesentium ratione corporis esse quisquam repudiandae ex voluptate nihil quibusdam voluptatum, 
nobis qui ut aliquid quaerat ipsa? Ad ab voluptates cumque error.
""";

print(type(of: multiLine)); // ? Output: String
print("\n \n====================");

print(multiLine);
/* 
  ? Output:
  Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
  Praesentium ratione corporis esse quisquam repudiandae ex voluptate nihil quibusdam voluptatum, 
  nobis qui ut aliquid quaerat ipsa? Ad ab voluptates cumque error.
*/
print("====================");


multiLine = """
  Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
  Praesentium ratione corporis esse quisquam repudiandae ex voluptate nihil quibusdam voluptatum, 
  nobis qui ut aliquid quaerat ipsa? Ad ab voluptates cumque error.
  """;
print(multiLine);
/* 
  ? Output:
  Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
  Praesentium ratione corporis esse quisquam repudiandae ex voluptate nihil quibusdam voluptatum, 
  nobis qui ut aliquid quaerat ipsa? Ad ab voluptates cumque error.
*/
print("====================");


multiLine = """
  Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
  Praesentium ratione corporis esse quisquam repudiandae ex voluptate nihil quibusdam voluptatum, 
  nobis qui ut aliquid quaerat ipsa? Ad ab voluptates cumque error.
""";
print(multiLine);
/* 
  ? Output:
    Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
    Praesentium ratione corporis esse quisquam repudiandae ex voluptate nihil quibusdam voluptatum, 
    nobis qui ut aliquid quaerat ipsa? Ad ab voluptates cumque error. 
*/
print("====================");


multiLine = """
  Lorem ipsum dolor sit amet, \
  consectetur adipisicing elit. \
  Praesentium ratione corporis esse quisquam
""";
print(multiLine); // ? Output:  Lorem ipsum dolor sit amet,   consectetur adipisicing elit.   Praesentium ratione corporis esse quisquam
print("====================");


multiLine = """
  
  Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
  
""";
print(multiLine);
/* 
  ? Output:
    
    Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
    
*/
print("====================");


multiLine = """
  
  Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
  
  Praesentium ratione corporis esse quisquam repudiandae ex voluptate nihil quibusdam voluptatum, 
 
""";
print(multiLine);
/* 
  ? Output:
    
    Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
    
    Praesentium ratione corporis esse quisquam repudiandae ex voluptate nihil quibusdam voluptatum, 
 
*/
print("====================");


multiLine += """
 
nobis qui ut aliquid quaerat ipsa? Ad ab voluptates cumque error.
 
""";
print(multiLine);
/* 
  ? Output:
    Lorem ipsum dolor sit amet, consectetur adipisicing elit. 
    
    Praesentium ratione corporis esse quisquam repudiandae ex voluptate nihil quibusdam voluptatum, 
    
  nobis qui ut aliquid quaerat ipsa? Ad ab voluptates cumque error. 
*/
print("====================");


print("""

Lorem ipsum dolor sit amet, consectetur adipisicing elit.

"""); // ? Output: Lorem ipsum dolor sit amet, consectetur adipisicing elit.

/* ----------------------------------------------------------------------------------- */

// * Special Characters in String Literals * //
print("\n \n---------- Special Characters in String Literals ---------- \n ");

print("\\Lorem ipsum dolor sit amet"); // ? Output: \Lorem ipsum dolor sit amet
print("\tLorem ipsum dolor sit amet"); // ? Output:       Lorem ipsum dolor sit amet
print("\'Lorem ipsum dolor sit amet\'"); // ? Output: 'Lorem ipsum dolor sit amet'
print("\"Lorem ipsum dolor sit amet\""); // ? Output: "Lorem ipsum dolor sit amet"
print("\n ");

print("Lorem ipsum \ndolor sit amet"); 
/* 
  ? Output:
  Lorem ipsum 
  dolor sit amet
*/
print("\n ");

print("Lorem ipsum \rdolor sit amet"); // ? Output: dolor sit amet
print("\"\"\' Lorem ipsum \'\"\""); // ? Output: ""' Lorem ipsum '""
print("\n ");

print("\u{1F418}"); // ? Output: 🐘
print("\u{1F0A1}"); // ? Output: 🂡
print("\u{2213}"); // ? Output: ∓
print("\u{00A9}"); // ? Output: ©
print("\n ");

text = "It's a Hamburger \"\u{1F354}\""; 
print(text); // ? Output: It's a Hamburger "🍔"

/* ----------------------------------------------------------------------------------- */

// * Extended String Delimiters * //
print("\n \n---------- Extended String Delimiters ---------- \n "); 

text = #"It's a Hamburger \"\u{1F354}\""#; 
print(text); // ? Output: It's a Hamburger \"\u{1F354}\"

text = #"It's a Hamburger \"\#u{1F354}\""#;
print(text); // ? Output: It's a Hamburger \"🍔\"

text = ###"It's a Hamburger \"\###u{1F354}\""###;
print(text); // ? Output: It's a Hamburger \"🍔\" 
print("\n ");

print(#"Lorem ipsum \rdolor sit amet"#); // ? Output: Lorem ipsum \rdolor sit amet
print(##"Lorem ipsum \ndolor sit amet"##); // ? Output: Lorem ipsum \ndolor sit amet
print("\n \n====================");

multiLine = #"""
 
  Lorem ipsum dolor sit amet, \n
  consectetur adipisicing elit.
 
"""#;
print(multiLine);

/* 
  ? Output:
   
    Lorem ipsum dolor sit amet, \n
    consectetur adipisicing elit.
 
*/
print("====================");


multiLine = #"""
 
  Lorem ipsum dolor sit amet, \#n 
  consectetur adipisicing elit.
 
"""#;
print(multiLine);

/* 
  ? Output:
   
    Lorem ipsum dolor sit amet,

    consectetur adipisicing elit.

*/
print("====================");


/* ----------------------------------------------------------------------------------- */

// * Initializing an Empty String * //
print("\n \n---------- Initializing an Empty String ---------- \n "); 

if text.isEmpty { // ? Output: Text is not empty
  print("Text is empty")
} else {
  print("Text is not empty")
}

text = "";
print(text.isEmpty ? "Text is empty" : "Text is not empty"); // ? Output: Text is empty

text = String();
print(text.isEmpty ? "Text is empty" : "Text is not empty"); // ? Output: Text is empty

text = " ";
print(text.isEmpty ? "Text is empty" : "Text is not empty"); // ? Output: Text is not empty

/* ----------------------------------------------------------------------------------- */

// * String Mutability * //
print("\n \n---------- String Mutability ---------- \n "); 

text += "\u{1F6AB}";
print(text); // ? Output:  🚫
print("\n \n====================");

text += multiLine;
print(text);

/* 
  ? Output:

    🚫 
    Lorem ipsum dolor sit amet, 
  
    consectetur adipisicing elit.
 
*/
print("====================");

/* ----------------------------------------------------------------------------------- */

// * Working with Characters * //
print("\n \n---------- Working with Characters ---------- \n "); 

for char in "\u{1F3A4} \"Microphone\"" {
  print(char, terminator: " + "); // ? Output: 🎤 +   + " + M + i + c + r + o + p + h + o + n + e + " + 
}
print("\n");

var char: Character = "M";
print(type(of: char)); // ? Output: Character
print(char); // ? Output: M

char = "\u{1F3A4}";
print(char); // ? Output: 🎤
print("\n");

var arrayChar: [Character] = [char, " ", "M", "i", "c"];
print(type(of: arrayChar)); // ? Output: Array<Character>
print(arrayChar); // ? Output: ["🎤", " ", "M", "i", "c"]

// text = arrayChar; // ! error: cannot assign value of type '[Character]' to type 'String'
text = String(arrayChar);
print(text); // ? Output: 🎤 Mic

/* ----------------------------------------------------------------------------------- */

// * Concatenating Strings and Characters * //
print("\n \n---------- Concatenating Strings and Characters ---------- \n "); 

var name = "สมชาย", surname = " ใจดี";

print(name); // ? Output: สมชาย
print(surname); // ? Output:  ใจดี

text = name + surname;
print(text); // ? Output: สมชาย ใจดี

name += surname;
print(name); // ? Output: สมชาย ใจดี

// text += char; // ! error: cannot convert value of type 'Character' to expected argument type 'String'
text.append(char);
print(name); // ? Output: สมชาย ใจดี🎤

print("\n \n====================");
print(multiLine + """
Hello \(name)
""");

/* 
  ? Output:
   
    Lorem ipsum dolor sit amet, 
  
    consectetur adipisicing elit.
  Hello สมชาย ใจดี
*/
print("====================");


print(multiLine + """
 
Hello \(name)
 
""");

/* 
  ? Output:
   
    Lorem ipsum dolor sit amet, 
  
    consectetur adipisicing elit.
  
  Hello สมชาย ใจดี

*/
print("====================");

/* ----------------------------------------------------------------------------------- */

// * String Interpolation * //
print("\n \n---------- String Interpolation ---------- \n "); 

let radius = 6;
// print("วงกลมมีพื้นที่ทั้งหมด: \u{03C0}\(radius)\u{00B2} = \(3.14 * (radius * radius))"); 
// ! error: cannot convert value of type 'Int' to expected argument type 'Double'

print("วงกลมนี้มีพื้นที่ทั้งหมด: \u{03C0}\(radius)\u{00B2} = \(3.14 * (Double(radius) * Double(radius)))"); 
// ? Output: วงกลมนี้มีพื้นที่ทั้งหมด: π6² = 113.04

print(#"วงกลมนี้มีพื้นที่ทั้งหมด: \u{03C0}\(radius)\u{00B2} = \(3.14 * (Double(radius) * Double(radius)))"#); 
// ? Output: วงกลมนี้มีพื้นที่ทั้งหมด: \u{03C0}\(radius)\u{00B2} = \(3.14 * (Double(radius) * Double(radius))) 

print(#"วงกลมนี้มีพื้นที่ทั้งหมด: \u{03C0}\(radius)\u{00B2} = \#(3.14 * (Double(radius) * Double(radius)))"#); 
// ? Output: วงกลมนี้มีพื้นที่ทั้งหมด: \u{03C0}\(radius)\u{00B2} = 113.04 

/* ----------------------------------------------------------------------------------- */

// * Extended Grapheme Clusters * //
print("\n \n---------- Extended Grapheme Clusters ---------- \n "); 

var precomposed: Character = "\u{0100}";
var decomposed: Character = "\u{0041}\u{0304}";
print("\(precomposed) === \(decomposed)"); // ? Output: Ā === Ā

precomposed = "\u{D55C}";
decomposed = "\u{1112}\u{1161}\u{11AB}";
print("\(precomposed) === \(decomposed)"); // ? Output: 한 === 한

decomposed = "\u{0100}\u{20DD}"
print(decomposed); // ? Output: Ā⃝

char = "\u{1F1F9}\u{1F1ED}";
print(char); // ? Output: 🇹🇭

/* ----------------------------------------------------------------------------------- */

// * Counting Characters * //
print("\n \n---------- Counting Characters ---------- \n "); 

text = String(char);
print("length of \(text) = \(text.count)"); // ? Output: length of 🇹🇭 = 1

text = "\u{1112}\u{1161}\u{11AB}";
print("length of \(text) = \(text.count)"); // ? Output: length of 한 = 1

text = "\u{D55C}";
print("length of \(text) = \(text.count)"); // ? Output: length of 한 = 1

text = "ทดสอบ \(String(char))";
print("length of \(text) = \(text.count)"); // ? Output: length of ทดสอบ 🇹🇭 = 7

/* ----------------------------------------------------------------------------------- */

// * String Indices * //
print("\n \n---------- String Indices ---------- \n "); 

var index = text.startIndex;

print(text) // ? Output: ทดสอบ 🇹🇭
print(type(of: index)); // ? Output: Index
print(text[text.startIndex]); // ? Output: ท
print("\n ");

index = text.index(before: text.endIndex);
print(index); // ? Output: Index(_rawBits: 1050631)
print(text[index]); // ? Output: 🇹🇭

print(text[text.index(after: text.startIndex)]); // ? Output: ด
print(text[text.index(text.startIndex, offsetBy: 3)]); // ? Output: อ
print(text[text.index(text.startIndex, offsetBy: 0)]); // ? Output: ท

for index in text.indices { // ? Output: ท ด ส อ บ   🇹🇭
  print("\(text[index]) ", terminator: "");
}

// print(text[0]); // ! error: 'subscript(_:)' is unavailable: cannot subscript String with an Int, use a String.Index instead.
// print(text[text.index(text.endIndex)]); // ! error: no exact matches in call to instance method 'index'
// print(text[text.index(after: text.endIndex)]); // ! Fatal error: String index is out of bounds
// print(text[text.index(text.startIndex)]); // ! error: no exact matches in call to instance method 'index'
// print(text[text.index(before: text.startIndex)]); // ! Fatal error: String index is out of bounds
// print(text[text.index(text.startIndex, offsetBy: 7)]); // ! Fatal error: String index is out of bounds
// print(text[text.index(text.startIndex, offsetBy: -1)]); // ! Fatal error: String index is out of bounds

/* ----------------------------------------------------------------------------------- */

// * Inserting * //
print("\n \n---------- Inserting ---------- \n "); 

text.insert("|", at: text.index(text.startIndex, offsetBy: 5));
print(text); // ? Output: ทดสอบ| 🇹🇭

text.insert("\u{270C}", at: text.index(before: text.endIndex));
print(text); // ? Output: ทดสอบ| ✌🇹🇭

// text.insert("Test", at: text.index(text.startIndex, offsetBy: 7)); // ! error: no exact matches in call to instance method 'insert'

text.insert(contentsOf: "Test", at: text.index(text.startIndex, offsetBy: 7));
print(text); // ? Output: ทดสอบ| Test✌🇹🇭

text.insert(contentsOf: "ท-", at: text.index(after: text.startIndex));
print(text); // ? Output: ทท-ดสอบ| Test✌🇹🇭

/* ----------------------------------------------------------------------------------- */

// * Removing * //
print("\n \n---------- Removing ---------- \n "); 

text.remove(at: text.index(before: text.endIndex));
print(text); // ? Output: ทท-ดสอบ| Test✌

text.remove(at: text.index(text.startIndex, offsetBy: 7));
print(text); // ? Output: ทท-ดสอบ Test✌

text.removeSubrange(text.index(after: text.startIndex)..<text.index(text.startIndex, offsetBy: 3));
print(text); // ? Output: ทดสอบ Test✌

text.removeSubrange(text.index(text.startIndex, offsetBy: 6)...text.index(text.startIndex, offsetBy: 9));
print(text); // ? Output: ทดสอบ ✌

/* ----------------------------------------------------------------------------------- */

// * Substrings * //
print("\n \n---------- Substrings ---------- \n "); 

var subString = text[text.index(text.startIndex, offsetBy: 5)...];
print(type(of: subString)) // ? Output: Substring
print(subString); // ? Output:  ✌

subString.remove(at: text.index(before: text.endIndex));
print(subString); // ? Output: 
print(text); // ? Output: ทดสอบ ✌

index = text.firstIndex(of: " ") ?? text.endIndex;
subString = text[index...];
print(subString); // ? Output:  ✌

index = text.firstIndex(of: "T") ?? text.startIndex;
subString = text[index...];
print(subString); // ? Output: ทดสอบ ✌

// text = subString; // ! error: cannot assign value of type 'String.SubSequence' (aka 'Substring') to type 'String' 
text = String(subString);
print(text); // ? Output: ทดสอบ ✌

/* ----------------------------------------------------------------------------------- */

// * String and Character Equality * //
print("\n \n---------- String and Character Equality ---------- \n "); 

if text == "ทดสอบ ✌" { // ? Output: ข้อความเหมือนกัน
  print("ข้อความเหมือนกัน");
}

if text == subString { // ? Output: ข้อความเหมือนกัน
  print("ข้อความเหมือนกัน");
}

text = "Hello \u{0041}\u{0304}";
print(text); // ? Output: Hello Ā

if text == "Hello \u{0100}" { // ? Output: ข้อความเหมือนกัน
  print("ข้อความเหมือนกัน");
}

var str = "\u{0397}ello";
text = "\u{0048}ello";

print(text); // ? Output: Hello
print(str); // ? Output: Нello
print("ข้อความ\(text == str ? "" : "ไม่")เหมือนกัน" ); // ? Output: ข้อความไม่เหมือนกัน

/* ----------------------------------------------------------------------------------- */

// * Prefix and Suffix Equality * //
print("\n \n---------- Prefix and Suffix Equality ---------- \n "); 

let romeoAndJuliet = [
  "Act 1 Scene 1: Verona, A public place",
  "Act 1 Scene 2: Capulet's mansion",
  "Act 1 Scene 3: A room in Capulet's mansion",
  "Act 1 Scene 4: A street outside Capulet's mansion",
  "Act 1 Scene 5: The Great Hall in Capulet's mansion",
  "Act 2 Scene 1: Outside Capulet's mansion",
  "Act 2 Scene 2: Capulet's orchard",
  "Act 2 Scene 3: Outside Friar Lawrence's cell",
  "Act 2 Scene 4: A street in Verona",
  "Act 2 Scene 5: Capulet's mansion",
  "Act 2 Scene 6: Friar Lawrence's cell"
];

var act2SceneCount = 0;
for scene in romeoAndJuliet {
  if scene.hasPrefix("Act 2") {
    act2SceneCount += 1
  }
}
print("มีฉากทั้งหมด \(act2SceneCount) ฉากในองค์ที่ 2"); // ? Output: มีฉากทั้งหมด 6 ฉากในองค์ที่ 2

var cellCount = 0, placeCount = 0;
for scene in romeoAndJuliet {
  if scene.hasSuffix("cell") {
    cellCount += 1;
  } else if scene.hasSuffix("place") {
    placeCount += 1;
  } 
}

print("มี \"cell\" ทั้งหมด \(cellCount) คำ"); // ? Output: มี "cell" ทั้งหมด 2 คำ
print("มี \"place\" ทั้งหมด \(placeCount) คำ"); // ? Output: มี "place" ทั้งหมด 1 คำ

/* ----------------------------------------------------------------------------------- */

// * UTF-8 Representation * //
print("\n \n---------- UTF-8 Representation ---------- \n "); 

text = "PC 💻";

for codeUnit in text.utf8 { // ? Output: 80, 67, 32, 240, 159, 146, 187,
  print("\(codeUnit)", terminator: ", ")
}

/* ----------------------------------------------------------------------------------- */

// * UTF-16 Representation * //
print("\n \n---------- UTF-16 Representation ---------- \n "); 

for codeUnit in text.utf16 { // ? Output: 80, 67, 32, 55357, 56507,
  print("\(codeUnit)", terminator: ", ")
}

/* ----------------------------------------------------------------------------------- */

// * Unicode Scalar Representation * //
print("\n \n---------- Unicode Scalar Representation ---------- \n "); 

for scalar in text.unicodeScalars { // ? Output: 80, 67, 32, 128187,
  print("\(scalar.value)", terminator: ", ")
}
print("");

for scalar in text.unicodeScalars { // ? Output: P, C,  , 💻, 
  print("\(scalar)", terminator: ", ")
}

/* ----------------------------------------------------------------------------------- */