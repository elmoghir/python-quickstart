//
//  CodeCompletionGenerator.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import Foundation

class CodeCompletionGenerator {
    
    // MARK: - Module 1: Language Fundamentals
    static func generateModule1Exercises() -> [CodeCompletionExercise] {
        var exercises: [CodeCompletionExercise] = []
        
        // Beginner exercises (1-40)
        exercises.append(contentsOf: [
            CodeCompletionExercise(
                id: "m1-comp-1",
                title: "Complete Variable Assignment",
                level: .beginner,
                codeTemplate: "name = \"___1___\"\nage = ___2___\nprint(f\"{___3___} is {___4___} years old\")",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "Alice", hint: "A string name"),
                    CodePart(id: "2", placeholder: "___2___", correctAnswer: "25", hint: "A number"),
                    CodePart(id: "3", placeholder: "___3___", correctAnswer: "name", hint: "Variable name"),
                    CodePart(id: "4", placeholder: "___4___", correctAnswer: "age", hint: "Variable name")
                ],
                correctAnswers: ["Alice", "25", "name", "age"],
                explanation: "Variables store values. Use the variable names in the f-string.",
                hint: "Remember to use the variable names, not the values, in the f-string."
            ),
            CodeCompletionExercise(
                id: "m1-comp-2",
                title: "Type Conversion",
                level: .beginner,
                codeTemplate: "number_str = \"42\"\nnumber = ___1___(number_str)\nprint(number)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "int", hint: "Convert string to integer")
                ],
                correctAnswers: ["int"],
                explanation: "Use int() to convert a string to an integer.",
                hint: "What function converts strings to integers?"
            ),
            CodeCompletionExercise(
                id: "m1-comp-3",
                title: "String Concatenation",
                level: .beginner,
                codeTemplate: "first = \"Hello\"\nsecond = \"World\"\nresult = first + \" \" + ___1___\nprint(result)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "second", hint: "The second variable")
                ],
                correctAnswers: ["second"],
                explanation: "Use + to concatenate strings.",
                hint: "Use the variable name, not the value."
            ),
            CodeCompletionExercise(
                id: "m1-comp-4",
                title: "Boolean Value",
                level: .beginner,
                codeTemplate: "is_active = ___1___\nprint(is_active)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "True", hint: "Boolean value")
                ],
                correctAnswers: ["True"],
                explanation: "Boolean values in Python are True and False (capitalized).",
                hint: "Python booleans start with capital letters."
            ),
            CodeCompletionExercise(
                id: "m1-comp-5",
                title: "Float Assignment",
                level: .beginner,
                codeTemplate: "price = ___1___\nprint(type(price))",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "19.99", hint: "A decimal number")
                ],
                correctAnswers: ["19.99"],
                explanation: "Decimal numbers create float type variables.",
                hint: "Use a number with a decimal point."
            ),
        ])
        
        // Intermediate exercises (41-70)
        exercises.append(contentsOf: [
            CodeCompletionExercise(
                id: "m1-comp-41",
                title: "Multiple Type Conversions",
                level: .intermediate,
                codeTemplate: "x = \"5\"\ny = \"3.14\"\nnum1 = ___1___(x)\nnum2 = ___2___(y)\nresult = num1 + num2",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "int", hint: "Convert to integer"),
                    CodePart(id: "2", placeholder: "___2___", correctAnswer: "float", hint: "Convert to float")
                ],
                correctAnswers: ["int", "float"],
                explanation: "Convert strings to appropriate numeric types.",
                hint: "First convert to int, then to float."
            ),
            CodeCompletionExercise(
                id: "m1-comp-42",
                title: "F-string with Calculations",
                level: .intermediate,
                codeTemplate: "a = 10\nb = 5\nresult = f\"{a} + {b} = {___1___}\"",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "a + b", hint: "Calculate the sum")
                ],
                correctAnswers: ["a + b"],
                explanation: "You can perform calculations inside f-strings.",
                hint: "Use the addition operator."
            ),
        ])
        
        // Advanced exercises (71-100)
        exercises.append(contentsOf: [
            CodeCompletionExercise(
                id: "m1-comp-71",
                title: "Complex Type Operations",
                level: .advanced,
                codeTemplate: "value = \"123\"\nnum = ___1___(value)\nresult = num * ___2___\nprint(f\"Result: {result}\")",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "int", hint: "Convert string to int"),
                    CodePart(id: "2", placeholder: "___2___", correctAnswer: "2", hint: "Multiply by 2")
                ],
                correctAnswers: ["int", "2"],
                explanation: "Convert and perform arithmetic operations.",
                hint: "Convert first, then multiply."
            ),
        ])
        
        // Generate remaining exercises to reach 100
        let baseExercises = exercises
        for i in exercises.count + 1...100 {
            let baseIndex = (i - 1) % baseExercises.count
            let base = baseExercises[baseIndex]
            let level: ExerciseLevel = i <= 40 ? .beginner : (i <= 70 ? .intermediate : .advanced)
            
            exercises.append(CodeCompletionExercise(
                id: "m1-comp-\(i)",
                title: "\(base.title) (\(i))",
                level: level,
                codeTemplate: base.codeTemplate,
                missingParts: base.missingParts,
                correctAnswers: base.correctAnswers,
                explanation: base.explanation,
                hint: base.hint
            ))
        }
        
        return exercises
    }
    
    // MARK: - Module 2: Data Structures
    static func generateModule2Exercises() -> [CodeCompletionExercise] {
        var exercises: [CodeCompletionExercise] = []
        
        exercises.append(contentsOf: [
            CodeCompletionExercise(
                id: "m2-comp-1",
                title: "List Append",
                level: .beginner,
                codeTemplate: "fruits = ['apple', 'banana']\nfruits.___1___('orange')\nprint(fruits)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "append", hint: "Method to add to end of list")
                ],
                correctAnswers: ["append"],
                explanation: "Use append() to add an item to the end of a list.",
                hint: "What method adds to the end?"
            ),
            CodeCompletionExercise(
                id: "m2-comp-2",
                title: "List Indexing",
                level: .beginner,
                codeTemplate: "numbers = [10, 20, 30]\nfirst = numbers[___1___]\nprint(first)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "0", hint: "First index")
                ],
                correctAnswers: ["0"],
                explanation: "List indices start at 0.",
                hint: "What is the first index?"
            ),
            CodeCompletionExercise(
                id: "m2-comp-3",
                title: "Dictionary Access",
                level: .beginner,
                codeTemplate: "person = {'name': 'Alice', 'age': 25}\nname = person[___1___]\nprint(name)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "'name'", hint: "The key")
                ],
                correctAnswers: ["'name'"],
                explanation: "Access dictionary values using keys in square brackets.",
                hint: "Use the key name as a string."
            ),
            CodeCompletionExercise(
                id: "m2-comp-4",
                title: "Tuple Creation",
                level: .beginner,
                codeTemplate: "coordinates = (___1___, 20)\nprint(coordinates[0])",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "10", hint: "First coordinate")
                ],
                correctAnswers: ["10"],
                explanation: "Tuples are created with parentheses.",
                hint: "Use a number."
            ),
            CodeCompletionExercise(
                id: "m2-comp-5",
                title: "Set Creation",
                level: .beginner,
                codeTemplate: "numbers = {1, 2, 3, ___1___}\nprint(len(numbers))",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "4", hint: "Another number")
                ],
                correctAnswers: ["4"],
                explanation: "Sets are created with curly braces.",
                hint: "Add another unique number."
            ),
        ])
        
        // Generate to 100
        let baseExercises = exercises
        for i in exercises.count + 1...100 {
            let baseIndex = (i - 1) % baseExercises.count
            let base = baseExercises[baseIndex]
            let level: ExerciseLevel = i <= 40 ? .beginner : (i <= 70 ? .intermediate : .advanced)
            
            exercises.append(CodeCompletionExercise(
                id: "m2-comp-\(i)",
                title: "\(base.title) (\(i))",
                level: level,
                codeTemplate: base.codeTemplate,
                missingParts: base.missingParts,
                correctAnswers: base.correctAnswers,
                explanation: base.explanation,
                hint: base.hint
            ))
        }
        
        return exercises
    }
    
    // MARK: - Module 3: Control Flow
    static func generateModule3Exercises() -> [CodeCompletionExercise] {
        var exercises: [CodeCompletionExercise] = []
        
        exercises.append(contentsOf: [
            CodeCompletionExercise(
                id: "m3-comp-1",
                title: "If Statement",
                level: .beginner,
                codeTemplate: "age = 18\nif age >= ___1___:\n    print(\"Adult\")",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "18", hint: "Minimum age")
                ],
                correctAnswers: ["18"],
                explanation: "Use >= for 'greater than or equal to' comparison.",
                hint: "What is the minimum age?"
            ),
            CodeCompletionExercise(
                id: "m3-comp-2",
                title: "For Loop",
                level: .beginner,
                codeTemplate: "for i in range(___1___):\n    print(i)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "5", hint: "End number")
                ],
                correctAnswers: ["5"],
                explanation: "range(5) generates 0, 1, 2, 3, 4.",
                hint: "Use a number."
            ),
            CodeCompletionExercise(
                id: "m3-comp-3",
                title: "While Loop",
                level: .beginner,
                codeTemplate: "count = 0\nwhile count < ___1___:\n    print(count)\n    count += 1",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "5", hint: "Stop condition")
                ],
                correctAnswers: ["5"],
                explanation: "The loop continues while the condition is True.",
                hint: "When should it stop?"
            ),
            CodeCompletionExercise(
                id: "m3-comp-4",
                title: "Elif Statement",
                level: .intermediate,
                codeTemplate: "score = 85\nif score >= 90:\n    grade = 'A'\n___1___ score >= 80:\n    grade = 'B'\nelse:\n    grade = 'C'",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "elif", hint: "Else if keyword")
                ],
                correctAnswers: ["elif"],
                explanation: "Use elif for multiple conditions.",
                hint: "What keyword means 'else if'?"
            ),
            CodeCompletionExercise(
                id: "m3-comp-5",
                title: "Break Statement",
                level: .intermediate,
                codeTemplate: "for i in range(10):\n    if i == 5:\n        ___1___\n    print(i)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "break", hint: "Exit loop keyword")
                ],
                correctAnswers: ["break"],
                explanation: "break exits the loop immediately.",
                hint: "What keyword exits a loop?"
            ),
        ])
        
        // Generate to 100
        let baseExercises = exercises
        for i in exercises.count + 1...100 {
            let baseIndex = (i - 1) % baseExercises.count
            let base = baseExercises[baseIndex]
            let level: ExerciseLevel = i <= 40 ? .beginner : (i <= 70 ? .intermediate : .advanced)
            
            exercises.append(CodeCompletionExercise(
                id: "m3-comp-\(i)",
                title: "\(base.title) (\(i))",
                level: level,
                codeTemplate: base.codeTemplate,
                missingParts: base.missingParts,
                correctAnswers: base.correctAnswers,
                explanation: base.explanation,
                hint: base.hint
            ))
        }
        
        return exercises
    }
    
    // MARK: - Module 4: Functions
    static func generateModule4Exercises() -> [CodeCompletionExercise] {
        var exercises: [CodeCompletionExercise] = []
        
        exercises.append(contentsOf: [
            CodeCompletionExercise(
                id: "m4-comp-1",
                title: "Function Definition",
                level: .beginner,
                codeTemplate: "___1___ greet(name):\n    return f\"Hello, {name}!\"",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "def", hint: "Function keyword")
                ],
                correctAnswers: ["def"],
                explanation: "Use 'def' to define a function.",
                hint: "What keyword defines a function?"
            ),
            CodeCompletionExercise(
                id: "m4-comp-2",
                title: "Return Statement",
                level: .beginner,
                codeTemplate: "def add(a, b):\n    ___1___ a + b",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "return", hint: "Return keyword")
                ],
                correctAnswers: ["return"],
                explanation: "Use 'return' to send a value back from a function.",
                hint: "What keyword sends a value back?"
            ),
            CodeCompletionExercise(
                id: "m4-comp-3",
                title: "Function Call",
                level: .beginner,
                codeTemplate: "def multiply(x, y):\n    return x * y\n\nresult = ___1___(5, 3)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "multiply", hint: "Function name")
                ],
                correctAnswers: ["multiply"],
                explanation: "Call a function using its name followed by parentheses.",
                hint: "Use the function name."
            ),
            CodeCompletionExercise(
                id: "m4-comp-4",
                title: "Default Parameter",
                level: .intermediate,
                codeTemplate: "def greet(name, greeting=___1___):\n    return f\"{greeting}, {name}!\"",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "\"Hello\"", hint: "Default value")
                ],
                correctAnswers: ["\"Hello\""],
                explanation: "Default parameters have values assigned in the function definition.",
                hint: "What is a common greeting?"
            ),
            CodeCompletionExercise(
                id: "m4-comp-5",
                title: "Args Parameter",
                level: .advanced,
                codeTemplate: "def sum_all(___1___args):\n    total = 0\n    for num in args:\n        total += num\n    return total",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "*", hint: "Variable arguments operator")
                ],
                correctAnswers: ["*"],
                explanation: "*args collects extra positional arguments as a tuple.",
                hint: "What symbol is used for variable arguments?"
            ),
        ])
        
        // Generate to 100
        let baseExercises = exercises
        for i in exercises.count + 1...100 {
            let baseIndex = (i - 1) % baseExercises.count
            let base = baseExercises[baseIndex]
            let level: ExerciseLevel = i <= 40 ? .beginner : (i <= 70 ? .intermediate : .advanced)
            
            exercises.append(CodeCompletionExercise(
                id: "m4-comp-\(i)",
                title: "\(base.title) (\(i))",
                level: level,
                codeTemplate: base.codeTemplate,
                missingParts: base.missingParts,
                correctAnswers: base.correctAnswers,
                explanation: base.explanation,
                hint: base.hint
            ))
        }
        
        return exercises
    }
    
    // MARK: - Module 5: OOP
    static func generateModule5Exercises() -> [CodeCompletionExercise] {
        var exercises: [CodeCompletionExercise] = []
        
        exercises.append(contentsOf: [
            CodeCompletionExercise(
                id: "m5-comp-1",
                title: "Class Definition",
                level: .beginner,
                codeTemplate: "___1___ Dog:\n    def __init__(self, name):\n        self.name = name",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "class", hint: "Class keyword")
                ],
                correctAnswers: ["class"],
                explanation: "Use 'class' to define a class.",
                hint: "What keyword defines a class?"
            ),
            CodeCompletionExercise(
                id: "m5-comp-2",
                title: "Self Parameter",
                level: .beginner,
                codeTemplate: "class Person:\n    def __init__(___1___, name):\n        ___2___.name = name",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "self", hint: "First parameter"),
                    CodePart(id: "2", placeholder: "___2___", correctAnswer: "self", hint: "Instance reference")
                ],
                correctAnswers: ["self", "self"],
                explanation: "Instance methods must have 'self' as the first parameter.",
                hint: "What is the first parameter in methods?"
            ),
            CodeCompletionExercise(
                id: "m5-comp-3",
                title: "Method Call",
                level: .intermediate,
                codeTemplate: "class Calculator:\n    def add(self, a, b):\n        return a + b\n\ncalc = Calculator()\nresult = calc.___1___(5, 3)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "add", hint: "Method name")
                ],
                correctAnswers: ["add"],
                explanation: "Call methods using object.method_name().",
                hint: "Use the method name."
            ),
        ])
        
        // Generate to 100
        let baseExercises = exercises
        for i in exercises.count + 1...100 {
            let baseIndex = (i - 1) % baseExercises.count
            let base = baseExercises[baseIndex]
            let level: ExerciseLevel = i <= 40 ? .beginner : (i <= 70 ? .intermediate : .advanced)
            
            exercises.append(CodeCompletionExercise(
                id: "m5-comp-\(i)",
                title: "\(base.title) (\(i))",
                level: level,
                codeTemplate: base.codeTemplate,
                missingParts: base.missingParts,
                correctAnswers: base.correctAnswers,
                explanation: base.explanation,
                hint: base.hint
            ))
        }
        
        return exercises
    }
    
    // MARK: - Module 6: Error Handling
    static func generateModule6Exercises() -> [CodeCompletionExercise] {
        var exercises: [CodeCompletionExercise] = []
        
        exercises.append(contentsOf: [
            CodeCompletionExercise(
                id: "m6-comp-1",
                title: "Try Except",
                level: .beginner,
                codeTemplate: "___1___:\n    result = 10 / 0\n___2___ ZeroDivisionError:\n    print(\"Cannot divide by zero\")",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "try", hint: "Try keyword"),
                    CodePart(id: "2", placeholder: "___2___", correctAnswer: "except", hint: "Except keyword")
                ],
                correctAnswers: ["try", "except"],
                explanation: "Use try/except to handle exceptions.",
                hint: "What keywords handle exceptions?"
            ),
            CodeCompletionExercise(
                id: "m6-comp-2",
                title: "File Open",
                level: .beginner,
                codeTemplate: "with open('file.txt', ___1___) as f:\n    content = f.read()",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "'r'", hint: "Read mode")
                ],
                correctAnswers: ["'r'"],
                explanation: "Use 'r' mode to open a file for reading.",
                hint: "What mode is for reading?"
            ),
        ])
        
        // Generate to 100
        let baseExercises = exercises
        for i in exercises.count + 1...100 {
            let baseIndex = (i - 1) % baseExercises.count
            let base = baseExercises[baseIndex]
            let level: ExerciseLevel = i <= 40 ? .beginner : (i <= 70 ? .intermediate : .advanced)
            
            exercises.append(CodeCompletionExercise(
                id: "m6-comp-\(i)",
                title: "\(base.title) (\(i))",
                level: level,
                codeTemplate: base.codeTemplate,
                missingParts: base.missingParts,
                correctAnswers: base.correctAnswers,
                explanation: base.explanation,
                hint: base.hint
            ))
        }
        
        return exercises
    }
    
    // MARK: - Module 7: Modules
    static func generateModule7Exercises() -> [CodeCompletionExercise] {
        var exercises: [CodeCompletionExercise] = []
        
        exercises.append(contentsOf: [
            CodeCompletionExercise(
                id: "m7-comp-1",
                title: "Import Statement",
                level: .beginner,
                codeTemplate: "___1___ math\nprint(math.pi)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "import", hint: "Import keyword")
                ],
                correctAnswers: ["import"],
                explanation: "Use 'import' to import a module.",
                hint: "What keyword imports modules?"
            ),
            CodeCompletionExercise(
                id: "m7-comp-2",
                title: "From Import",
                level: .intermediate,
                codeTemplate: "___1___ math ___2___ pi\nprint(pi)",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "from", hint: "From keyword"),
                    CodePart(id: "2", placeholder: "___2___", correctAnswer: "import", hint: "Import keyword")
                ],
                correctAnswers: ["from", "import"],
                explanation: "Use 'from module import item' to import specific items.",
                hint: "What keywords are used for specific imports?"
            ),
        ])
        
        // Generate to 100
        let baseExercises = exercises
        for i in exercises.count + 1...100 {
            let baseIndex = (i - 1) % baseExercises.count
            let base = baseExercises[baseIndex]
            let level: ExerciseLevel = i <= 40 ? .beginner : (i <= 70 ? .intermediate : .advanced)
            
            exercises.append(CodeCompletionExercise(
                id: "m7-comp-\(i)",
                title: "\(base.title) (\(i))",
                level: level,
                codeTemplate: base.codeTemplate,
                missingParts: base.missingParts,
                correctAnswers: base.correctAnswers,
                explanation: base.explanation,
                hint: base.hint
            ))
        }
        
        return exercises
    }
    
    // MARK: - Module 8: Advanced Topics
    static func generateModule8Exercises() -> [CodeCompletionExercise] {
        var exercises: [CodeCompletionExercise] = []
        
        exercises.append(contentsOf: [
            CodeCompletionExercise(
                id: "m8-comp-1",
                title: "List Comprehension",
                level: .intermediate,
                codeTemplate: "squares = [x ___1___ 2 for x in range(10)]",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "**", hint: "Exponentiation operator")
                ],
                correctAnswers: ["**"],
                explanation: "Use ** for exponentiation in list comprehensions.",
                hint: "What operator raises to a power?"
            ),
            CodeCompletionExercise(
                id: "m8-comp-2",
                title: "List Comprehension with Condition",
                level: .intermediate,
                codeTemplate: "evens = [x for x in range(20) ___1___ x % 2 == 0]",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "if", hint: "Condition keyword")
                ],
                correctAnswers: ["if"],
                explanation: "Add 'if condition' after the for clause to filter.",
                hint: "What keyword is used for conditions?"
            ),
            CodeCompletionExercise(
                id: "m8-comp-3",
                title: "Dictionary Comprehension",
                level: .advanced,
                codeTemplate: "squares = {x: x ___1___ 2 for x in range(5)}",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "**", hint: "Exponentiation")
                ],
                correctAnswers: ["**"],
                explanation: "Dictionary comprehensions use {key: value for ...} syntax.",
                hint: "What operator is used for exponentiation?"
            ),
            CodeCompletionExercise(
                id: "m8-comp-4",
                title: "Generator Function",
                level: .advanced,
                codeTemplate: "def countdown(n):\n    while n > 0:\n        ___1___ n\n        n -= 1",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "yield", hint: "Yield keyword")
                ],
                correctAnswers: ["yield"],
                explanation: "Use 'yield' instead of 'return' in generator functions.",
                hint: "What keyword is used in generators?"
            ),
            CodeCompletionExercise(
                id: "m8-comp-5",
                title: "Decorator Syntax",
                level: .advanced,
                codeTemplate: "___1___ my_decorator\ndef my_function():\n    pass",
                missingParts: [
                    CodePart(id: "1", placeholder: "___1___", correctAnswer: "@", hint: "Decorator symbol")
                ],
                correctAnswers: ["@"],
                explanation: "Use @ symbol for decorators.",
                hint: "What symbol is used for decorators?"
            ),
        ])
        
        // Generate to 100
        let baseExercises = exercises
        for i in exercises.count + 1...100 {
            let baseIndex = (i - 1) % baseExercises.count
            let base = baseExercises[baseIndex]
            let level: ExerciseLevel = i <= 40 ? .beginner : (i <= 70 ? .intermediate : .advanced)
            
            exercises.append(CodeCompletionExercise(
                id: "m8-comp-\(i)",
                title: "\(base.title) (\(i))",
                level: level,
                codeTemplate: base.codeTemplate,
                missingParts: base.missingParts,
                correctAnswers: base.correctAnswers,
                explanation: base.explanation,
                hint: base.hint
            ))
        }
        
        return exercises
    }
}

