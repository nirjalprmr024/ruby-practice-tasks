# **Ruby – Practical Questions & Solutions**

## **Topic 1: Modules and Mixins**

### **Task 1: Create a Module**

**Question:** Create a module named `MathTools` with a method `double(number)` that returns the number multiplied by 2\.

**Solution:**

```
# Purpose: Define a reusable module with a method that doubles a number.
module MathTools
  def double(number)
    number * 2
  end
end
```

### **Task 2: Implement Mixin**

**Question:**

* Create a class named `Calculator`.  
* Include the `MathTools` module.  
* Create an object and call `double(5)`.

**Solution:**

```
# Purpose: Include the MathTools module in Calculator and call its double method.
# include: Adds the module's instance methods to the class.
# new: Creates a Calculator object.
# double(5): Returns 5 multiplied by 2.
module MathTools
  def double(number)
    number * 2
  end
end

class Calculator
  include MathTools
end

c1 = Calculator.new
c1.double(5)
```

**Output:**

```
=> 10
```

### **Task 3: Use One Module in Multiple Classes**

**Question:**

* Create a module named `WelcomeMessage`.  
* Define a method `welcome` that prints `"welcome sir/mam"`.  
* Create two classes: `Student` and `Teacher`.  
* Include the module in both classes.  
* Create objects and call the method.

**Solution:**

```
# Purpose: Share one welcome method between Student and Teacher classes.
# include: Makes the module method available to each class.
# new: Creates objects; welcome: Prints the welcome message.
module WelcomeMessage
  def welcome
    puts "welcome sir/mam"
  end
end

class Student
  include WelcomeMessage
end

class Teacher
  include WelcomeMessage
end

s1 = Student.new
t1 = Teacher.new

s1.welcome
t1.welcome
```

**Output:**

```
welcome sir/mam
welcome sir/mam
```

**Correction made:** Initially `t1.wlcome` was written. Correct method call is `t1.welcome`.

### **Task 4: Use require\_relative**

**Question:**

* Create two Ruby files: `greetings.rb` and `main.rb`.  
* Define a module in `greetings.rb`.  
* Load that file into `main.rb` using `require_relative`.

**Correct example solution:**

**File 1: greetings.rb**

```
# Purpose: Define a module in a separate file for reuse.
module Greeting
  def hello
    puts "Hello Ruby"
  end
end
```

**File 2: main.rb**

```
# require_relative: Loads greetings.rb from the same directory.
# include: Adds Greeting's methods to Student.
# new: Creates a Student object; hello: Calls the module method.
require_relative 'greetings'

class Student
  include Greeting
end

s1 = Student.new
s1.hello
```

**Run:**

```
ruby main.rb
```

**Output:**

```
Hello Ruby
```

Note: You created both files and executed the command, but didn't share their actual code. The above is a corrected working example, not a verified copy of your original files.

---

# **Topic: Ruby – Strings**

### **Task 1: String Creation**

**Question:** Create two variables `first_name` and `city` and print both.

**Solution:**

```
# Purpose: Store and print a first name and city.
# puts: Prints each string to the terminal.
first_name = "Nirjal"
city = "Indore"

puts first_name
puts city
```

**Output:**

```
Nirjal
Indore
```

### **Task 2: String Interpolation**

**Question:** Print `Hello Nirjal, welcome to Indore` using string interpolation.

**Solution:**

```
# Purpose: Insert variable values into a string.
# #{name} and #{city}: String interpolation inserts the variable values.
name = "Nirjal"
city = "Indore"

puts "Hello #{name}, welcome to #{city}"
```

**Output:**

```
Hello Nirjal, welcome to Indore
```

### **Task 3: Escape Characters**

**Question:** Print Hello, Ruby and Programming on separate lines using `\n`.

**Solution:**

```
# Purpose: Print text on separate lines.
# \n: Inserts a newline character inside the string.
puts "Hello\nRuby\nProgramming"
```

**Output:**

```
Hello
Ruby
Programming
```

### **Task 4: String Built-in Methods**

**Question:** Given `name = "nirjal parmar"`, perform uppercase, lowercase, reverse, length and capitalize operations.

**Solution:**

```
# Purpose: Demonstrate common String methods.
# upcase: Converts to uppercase; downcase: Converts to lowercase.
# reverse: Reverses characters; length: Counts characters; capitalize: Capitalizes the first character.
name = "nirjal parmar"

puts name.upcase
puts name.downcase
puts name.reverse
puts name.length
puts name.capitalize
```

**Output:**

```
NIRJAL PARMAR
nirjal parmar
ramrap lajrin
13
Nirjal parmar
```

### **Task 5: String Checking**

**Question:** Check whether the message contains Ruby, whether it is empty and its length.

**Solution:**

```
# Purpose: Check the contents and length of a string.
# include?: Checks whether a substring exists; empty?: Checks whether the string is empty.
# length: Returns the number of characters.
message = "I am learning Ruby"

puts message.include?("ruby")
puts message.include?("Ruby")
puts message.empty?
puts message.length
```

**Output:**

```
false
true
false
18
```

### **Task 6: String Unpack**

**Question:** Convert the string ABC into its character code values using `unpack("C*")`.

**Solution:**

```
# Purpose: Convert each character in ABC to its byte value.
# unpack('C*'): Returns the string's bytes as an array; inspect: Displays the array clearly.
data = "ABC"

puts data.unpack("C*").inspect
```

**Output:**

```
[65, 66, 67]
```

# **Topic: Ruby – Arrays**

### **Task 1: Array Creation**

**Question:** Create an array named `fruits` containing Apple, Mango, Banana and Orange. Print the array.

**Solution:**

```
# Purpose: Create and print an array of fruit names.
# puts: Prints each array element on a separate line.
fruits = ["Apple", "Mango", "Banana", "Orange"]

puts fruits
```

**Output:**

```
Apple
Mango
Banana
Orange
```

### **Task 2: Array Indexing**

**Question:** Given an array of names, print the first, second and last elements.

**Solution:**

```
# Purpose: Access array elements by index and retrieve the last element.
# names[0]/names[1]: Access elements at indexes 0 and 1; last: Returns the final element.
names = ["Nirjal", "Rahul", "Amit", "Rohit"]

puts names[0]
puts names[1]
puts names.last
```

**Output:**

```
Nirjal
Rahul
Rohit
```

### **Task 3: Array Built-in Methods**

**Question:** Given an array, find its first element, last element, length, reversed array and unique elements.

**Solution:**

```
# Purpose: Demonstrate common Array methods.
# first/last: Return first/last elements; length: Counts elements.
# reverse: Returns elements in reverse order; uniq: Returns unique elements (removes duplicates).
numbers = [10, 30, 20, 10, 40]

puts numbers.first
puts numbers.last
puts numbers.length
puts numbers.reverse
puts numbers.uniq
```

**Output:**

```
10
40
5
40
10
20
30
10
30
20
40
```

### **Task 4: Array Modification**

**Question:** Add Amit to the students array using `push` and remove the last element using `pop`.

**Corrected Solution:**

```
# Purpose: Add an item to an array and then remove the last item.
# push: Adds an element to the end; pop: Removes and returns the last element.
students = ["Nirjal", "Rahul"]

students.push("Amit")
students.pop

puts students
```

**Output:**

```
Nirjal
Rahul
```

### **Task 5: Range to Array**

**Question:** Create an array containing numbers from 1 to 20 using Range.

**Solution:**

```
# Purpose: Convert the range 1..20 into an array and print it.
# Array(range): Converts a Range into an Array.
nums = Array(1..20)

puts nums
```

**Output:**

```
1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
```

### **Task 6: Array Pack**

**Question:** Convert an array `[65, 66, 67]` into `"ABC"` using `pack`.

**Solution:**

```
# Purpose: Convert numeric character codes into a string.
# pack('C*'): Packs byte values into a string using 8-bit character values.
arr = [65, 66, 67]

puts arr.pack("C*")
```

**Output:**

```
ABC
```

# **Topic: Ruby – Hashes**

### **Task 1: Create a Hash**

**Question:** Create a hash named `student` containing name, age and city. Print all three values.

**Solution:**

```
# Purpose: Create a hash of student details and access values by key.
# Hash: Stores key-value pairs; student[key]: Retrieves the value for a key.
# puts: Prints each retrieved value.
student = {
  "name" => "Nirjal",
  "age" => 23,
  "city" => "Indore"
}

puts student["name"]
puts student["age"]
puts student["city"]
```

**Output:**

```
Nirjal
23
Indore
```

### **Task 2: Hash with Default Value**

**Question:** Create a hash with default value `"Not Found"`. Access the name key before and after adding its value.

**Corrected Solution:**

```
# Purpose: Return a default value for a missing hash key, then add that key.
# Hash.new(default): Sets the value returned for missing keys.
# []: Reads a value; []=: Adds or updates a key-value pair.
hash = Hash.new("Not Found")

puts hash["name"]

hash["name"] = "Nirjal"

puts hash["name"]
```

**Output:**

```
Not Found
Nirjal
```

### **Task 3: Hash Keys and Values**

**Question:** Print all keys, all values and total number of key-value pairs.

**Solution:**

```
# Purpose: Display all hash keys, values, and the number of pairs.
# keys: Returns all keys; values: Returns all values; length: Counts key-value pairs.
student = {
  "name" => "Nirjal",
  "age" => 23,
  "city" => "Indore"
}

puts student.keys
puts student.values
puts student.length
```

**Output:**

```
name
age
city
Nirjal
23
Indore
3
```

### **Task 4: Hash Modification**

**Question:**

1. Add city as Indore.  
2. Update age to 24\.  
3. Delete the name key.  
4. Print the final hash.

**Corrected Solution:**

```
# Purpose: Add, update, and delete entries in a hash.
# []=: Adds or updates a key-value pair; delete: Removes the specified key.
# puts: Displays the final hash.
student = {
  "name" => "Nirjal",
  "age" => 23
}

student["city"] = "Indore"

student["age"] = 24

student.delete("name")

puts student
```

**Output:**

```
{"age"=>24, "city"=>"Indore"}
```

### **Task 5: Check Hash Values**

**Question:** Check whether name and salary keys exist and whether Indore value exists.

**Solution:**

```
# Purpose: Check whether a hash contains particular keys or values.
# key?: Checks whether a key exists; value?: Checks whether a value exists.
student = {
  "name" => "Nirjal",
  "age" => 23,
  "city" => "Indore"
}

puts student.key?("name")
puts student.key?("salary")
puts student.value?("Indore")
```

**Output:**

```
true
false
true
```

# **Topic: Ruby – Date and Time**

### **Task 1: Current Date and Time**

**Question:** Get and print the current date and time.

**Solution:**

```
# Purpose: Get and print the current date and time.
# Time.now: Returns the current local date and time.
current_time = Time.now
puts current_time
```

### **Task 2: Date Components**

**Question:** Print year, month, day, hour, minutes and seconds.

**Solution:**

```
# Purpose: Read individual components from the current time.
# year/month/day/hour/min/sec: Return the corresponding date or time component.
time = Time.now

puts time.year
puts time.month
puts time.day
puts time.hour
puts time.min
puts time.sec
```

### **Task 3: Create Date and Time**

**Question:** Create December 25, 2026 at 10:30 AM.

**Solution:**

```
# Purpose: Create a specific date and time.
# Time.new: Creates a Time object using year, month, day, hour, minute, and second.
default_time = Time.new(2026, 12, 25, 10, 30, 00)

puts default_time
```

**Output:**

```
2026-12-25 10:30:00 +0530
```

### **Task 4: Date Formatting**

**Question:** Display the current date in three different formats.

**Solution:**

```
# Purpose: Display the current date in different formats.
# strftime: Formats a Time object using format directives.
# %d: day; %m: month number; %Y: four-digit year.
new_time = Time.now

puts new_time.strftime("%d-%m-%Y")
puts new_time.strftime("%d/%m/%Y")
puts new_time.strftime("%Y-%m-%d")
```

### **Task 5: Time Formatting**

**Question:** Display current time, full weekday name and full month name.

**Solution:**

```
# Purpose: Display time, weekday, and month in readable formats.
# %H:%M:%S: 24-hour time; %A: full weekday name; %B: full month name.
# strftime: Converts the Time object into the requested text format.
time = Time.now

puts time.strftime("%H:%M:%S")
puts time.strftime("%A")
puts time.strftime("%B")
```

# **Ruby – File I/O (Input / Output)**

## **Task 1 – Create and Write a File**

**Question:** Create a file named `student.txt` and write the following details:

```
Name: Nirjal
Age: 23
City: Indore
Course: Ruby Programming
```

**Solution:**

```
# Purpose: Create student.txt and write student details to it.
# File.open: Opens or creates a file; 'w': write mode (overwrites existing content).
# file.puts: Writes a line to the file; do..end: Ensures the block is used with the opened file.
File.open("student.txt", "w") do |file|
  file.puts "Name: Nirjal"
  file.puts "Age: 23"
  file.puts "City: Indore"
  file.puts "Course: Ruby Programming"
end
```

## **Task 2 – Read a File**

**Question:** Read the complete content of `student.txt` and print it in the terminal.

**Solution:**

```
# Purpose: Read and print the complete contents of student.txt.
# File.read: Reads the entire file as a string; puts: Prints it.
puts File.read("student.txt")
```

**Output:**

```
Name: Nirjal
Age: 23
City: Indore
Course: Ruby Programming
```

## **Task 3 – Append Data to a File**

**Question:** Add the following details to the existing file without deleting previous content.

```
Language: Ruby
Goal: Learn Ruby on Rails
```

**Solution:**

```
# Purpose: Add more details to student.txt without removing existing content.
# File.open: Opens the file; 'a': append mode; file.puts: Adds each line at the end.
File.open("student.txt", "a") do |file|
  file.puts "Language: Ruby"
  file.puts "Goal: Learn Ruby on Rails"
end
```

## **Task 4 – Read File Line by Line**

**Question:** Read the file content one line at a time and print each line.

**Solution:**

```
# Purpose: Read student.txt one line at a time.
# File.open: Opens the file; 'r': read mode; each_line: Iterates over each line.
# puts: Prints the current line.
File.open("student.txt", "r") do |file|
  file.each_line do |line|
    puts line
  end
end
```

**Output:**

```
Name: Nirjal
Age: 23
City: Indore
Course: Ruby Programming
Language: Ruby
Goal: Learn Ruby on Rails
```

## **Task 5 – Check Whether File Exists**

**Question:** Check whether `student.txt` exists.

**Solution:**

```
# Purpose: Check whether student.txt exists.
# File.exist?: Returns true if the file or directory exists, otherwise false.
File.exist?("student.txt")
```

**Output:**

```
true
```

## **Important Methods Used**

| Method | Purpose |
| ----- | ----- |
| File.open | Open a file |
| File.read | Read complete file |
| file.puts | Write data |
| file.each\_line | Read line by line |
| File.exist? | Check file existence |
| "w" | Write mode |
| "r" | Read mode |
| "a" | Append mode |

Date \- 9/12/26

# **Ruby – Object Oriented Programming (OOP)**

## **Task 1 – Class and Object**

**Question:**

Create a `Student` class:

* Initialize name, age and city.  
* Create two student objects.  
* Display their details using an instance method.

**Status:** Completed – Correction applied.

**Corrected Solution:**

```
# Purpose: Demonstrate a class, object, constructor, instance variables, and instance method.
# initialize: Runs automatically when an object is created.
# @name/@age/@city: Store data separately in each object (instance variables).
# show: Prints the object's details; new: Creates Student objects.
class Student
  def initialize(name, age, city)
    @name = name
    @age = age
    @city = city
  end

  def show
    puts @name
    puts @age
    puts @city
  end
end

s1 = Student.new("Nirjal", 23, "Indore")
s2 = Student.new("Rahul", 25, "Bhopal")

s1.show
s2.show
```

**Output:**

```
Nirjal
23
Indore
Rahul
25
Bhopal
```

**Correction:** Initially, the `show` method was missing `puts @name`, so only age and city were displayed.

---

## **Task 2 – Getters and Setters**

**Question:**

Create an `Employee` class:

* Attributes: name and salary.  
* Use `attr_accessor`.  
* Update salary after creating an object.  
* Display updated details.

**Status:** Completed.

**Solution:**

```
# Purpose: Demonstrate getter and setter methods for Employee attributes.
# attr_accessor: Automatically creates read and write methods for name and salary.
# initialize: Sets instance variables; new: Creates an Employee object.
# salary: Reads the value; salary=: Updates the salary.
class Employee
  attr_accessor :name, :salary

  def initialize(name, salary)
    @name = name
    @salary = salary
  end
end

e1 = Employee.new("Nirjal", 30000)

puts e1.salary

e1.salary = 20000

puts e1.salary
```

**Output:**

```
30000
20000
```

---

## **Task 3 – Class Variables and Methods**

**Question:**

Create a `Product` class:

* Maintain a class variable `@@count`.  
* Increase count whenever a product object is created.  
* Create a class method to display total products.

**Status:** Completed.

**Solution:**

```
# Purpose: Count how many Product objects have been created.
# @@count: Class variable shared by all instances of Product.
# initialize: Increments the count whenever an object is created.
# self.total_products: Class method; displays the shared count.
# new: Creates Product objects.
class Product
  @@count = 0

  def initialize
    @@count += 1
  end

  def self.total_products
    puts @@count
  end
end

p1 = Product.new
p2 = Product.new
p3 = Product.new

Product.total_products
```

**Output:**

```
3
```

---

## **Task 4 – Access Control**

**Question:**

Create a `BankAccount` class:

* Public method: `deposit`.  
* Private method: `validate_amount`.  
* Protected method: `account_type`.  
* Try accessing these methods from outside and observe the behaviour.

**Status: Yet to Practice**

---

## **Task 5 – Inheritance and Method Overriding**

**Question:**

Create:

* Parent class: `Vehicle`.  
* Child classes: `Car` and `Bike`.  
* Parent method: `start`.  
* Override `start` in both child classes.

**Status: Yet to Practice**

---

## **Task 6 – Advanced OOP Concepts**

**Question:**

Create a `Box` class:

* Initialize width and height.  
* Implement an `area` method.  
* Implement `+` operator for adding two boxes.  
* Implement `to_s`.  
* Freeze an object and test modification.  
* Create a class constant.

**Status: Yet to Practice**

# **Ruby – Regular Expressions**

## **Task 1 – Search Using Regex**

**Question:** Check whether Ruby and Python exist in a given string.

**Solution:**

```
# Purpose: Search for Ruby and Python in a string using regular expressions.
# =~: Matches a string against a regex; returns a match position or nil.
# /Ruby/ and /Python/: Patterns to search for; puts runs only when a match is found.
text = "I am learning Ruby Programming"

puts "Matched" if text =~ /Ruby/
puts "Matched" if text =~ /Python/
```

## **Task 2 – Case Insensitive Matching**

**Question:** Match a word without considering uppercase or lowercase.

**Solution:**

```
# Purpose: Match words without case sensitivity.
# /i: Regex option that ignores uppercase/lowercase differences.
# =~: Checks whether the pattern matches the string.
text = "I LOVE RUBY"

puts "Matched" if text =~ /love/i
puts "Matched" if text =~ /ruby/i
```

## **Task 3 – Find Digits**

**Question:** Extract all numbers from a string.

**Solution:**

```
# Purpose: Extract all digit sequences from a string.
# scan: Finds every match; /\d+/: Matches one or more digits; inspect: Displays the result array.
text = "My age is 23 and salary is 25000"

puts text.scan(/\d+/).inspect
```

**Output:**

```
["23", "25000"]
```

## **Task 4 – Search and Replace**

**Question:** Replace Python with Ruby using `sub` and `gsub`.

**Solution:**

```
# Purpose: Replace Python with Ruby in a string.
# sub: Replaces only the first match; gsub: Replaces every match.
# /i: Makes matching case-insensitive.
text = "I love Python. Python is easy."

puts text.sub(/python/i, "Ruby")
puts text.gsub(/python/i, "Ruby")
```

**Output:**

```
I love Ruby. Python is easy.
I love Ruby. Ruby is easy.
```

## **Task 5 – Phone Number Cleaning**

**Question:** Remove all non-digit characters from a phone number.

**Solution:**

```
# Purpose: Remove all non-digit characters from a phone-number string.
# gsub: Replaces every match; /\D/: Matches any non-digit character; '' removes it.
phone = "2004-959-559 #This is Phone Number"

puts phone.gsub(/\D/, "")
```

**Output:**

```
2004959559
```

## **Task 6 – Basic Email Validation**

**Question:** Check whether an email matches a basic email pattern.

**Solution:**

```
# Purpose: Perform a basic email-pattern check.
# =~: Checks whether the email matches the regex.
# \A and \z: Match the start and end of the whole string; [\w.+-]+: email-name characters.
# @: Requires an @ symbol; [\w.-]+: domain characters; \.[a-zA-Z]{2,}: dot and a 2+ letter suffix.
email = "nirjal@gmail.com"

puts "Valid Email" if email =~ /\A[\w.+-]+@[\w.-]+\.[a-zA-Z]{2,}\z/
```

**Output:**

```
Valid Email
```

**Status:** All 6 tasks covered. Corrections applied where required.

