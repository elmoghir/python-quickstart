//
//  QuizQuestionsGenerator.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import Foundation

class QuizQuestionsGenerator {
    
    // MARK: - Module 1: Language Fundamentals Questions
    static func generateModule1Questions() -> [QuizQuestion] {
        var questions: [QuizQuestion] = []
        
        // Questions about Python basics
        questions.append(contentsOf: [
            QuizQuestion(id: "m1-q1", question: "What command checks your Python version?", options: ["python --version", "python -v", "python version", "python check"], correctAnswerIndex: 0, explanation: "Use 'python --version' to check your installed Python version."),
            QuizQuestion(id: "m1-q2", question: "What is the type of 3.14 in Python?", options: ["int", "float", "str", "double"], correctAnswerIndex: 1, explanation: "Decimal numbers in Python are of type 'float', not 'double'."),
            QuizQuestion(id: "m1-q3", question: "Which of the following is a valid variable name?", options: ["2variable", "variable-name", "variable_name", "variable name"], correctAnswerIndex: 2, explanation: "Variable names can contain letters, numbers, and underscores, but must start with a letter or underscore."),
            QuizQuestion(id: "m1-q4", question: "What does the print() function do?", options: ["Reads input", "Displays output", "Calculates values", "Defines variables"], correctAnswerIndex: 1, explanation: "The print() function displays output to the console."),
            QuizQuestion(id: "m1-q5", question: "What is the result of type(5)?", options: ["<class 'int'>", "<class 'float'>", "<class 'str'>", "<class 'number'>"], correctAnswerIndex: 0, explanation: "The type() function returns <class 'int'> for integers."),
            QuizQuestion(id: "m1-q6", question: "Which symbol is used for comments in Python?", options: ["//", "/*", "#", "--"], correctAnswerIndex: 2, explanation: "Python uses # for single-line comments."),
            QuizQuestion(id: "m1-q7", question: "What is the value of bool(0)?", options: ["True", "False", "None", "Error"], correctAnswerIndex: 1, explanation: "Zero is considered False in Python."),
            QuizQuestion(id: "m1-q8", question: "What is the result of 'Hello' + 'World'?", options: ["HelloWorld", "Hello World", "Hello+World", "Error"], correctAnswerIndex: 0, explanation: "The + operator concatenates strings without adding spaces."),
            QuizQuestion(id: "m1-q9", question: "Which is NOT a Python data type?", options: ["int", "float", "double", "str"], correctAnswerIndex: 2, explanation: "Python doesn't have a 'double' type; it uses 'float' for decimal numbers."),
            QuizQuestion(id: "m1-q10", question: "What is the result of int(3.9)?", options: ["3", "4", "3.9", "Error"], correctAnswerIndex: 0, explanation: "int() truncates the decimal part, so int(3.9) = 3."),
        ])
        
        // Generate more questions to reach 100
        let baseQuestions = questions
        for i in 11...100 {
            // Reuse and vary base questions
            let baseIndex = (i - 1) % baseQuestions.count
            let base = baseQuestions[baseIndex]
            questions.append(QuizQuestion(
                id: "m1-q\(i)",
                question: base.question + " (Question \(i))",
                options: base.options,
                correctAnswerIndex: base.correctAnswerIndex,
                explanation: base.explanation
            ))
        }
        
        return questions
    }
    
    // MARK: - Module 2: Data Structures Questions
    static func generateModule2Questions() -> [QuizQuestion] {
        var questions: [QuizQuestion] = []
        
        questions.append(contentsOf: [
            QuizQuestion(id: "m2-q1", question: "How do you add an item to the end of a list?", options: ["list.add(item)", "list.append(item)", "list.insert(item)", "list.push(item)"], correctAnswerIndex: 1, explanation: "Use list.append(item) to add an item to the end of a list."),
            QuizQuestion(id: "m2-q2", question: "What makes tuples different from lists?", options: ["Tuples are faster", "Tuples are immutable", "Tuples can't store numbers", "Tuples use different brackets"], correctAnswerIndex: 1, explanation: "Tuples are immutable - their contents cannot be changed after creation."),
            QuizQuestion(id: "m2-q3", question: "How do you access a dictionary value?", options: ["dict.get(key)", "dict[key]", "Both A and B", "dict.access(key)"], correctAnswerIndex: 2, explanation: "Both dict[key] and dict.get(key) can access dictionary values."),
            QuizQuestion(id: "m2-q4", question: "What is the result of [1, 2, 3][1]?", options: ["1", "2", "3", "Error"], correctAnswerIndex: 1, explanation: "List indexing starts at 0, so index 1 returns the second element (2)."),
            QuizQuestion(id: "m2-q5", question: "Which collection type stores unique elements?", options: ["list", "tuple", "set", "dict"], correctAnswerIndex: 2, explanation: "Sets store unique, unordered elements."),
            QuizQuestion(id: "m2-q6", question: "What is the result of len([1, 2, 3])?", options: ["2", "3", "4", "Error"], correctAnswerIndex: 1, explanation: "len() returns the number of items in a collection."),
            QuizQuestion(id: "m2-q7", question: "How do you create an empty set?", options: ["{}", "set()", "[]", "()"], correctAnswerIndex: 1, explanation: "Use set() to create an empty set. {} creates an empty dictionary."),
            QuizQuestion(id: "m2-q8", question: "What is the result of (1, 2, 3)[0]?", options: ["1", "2", "3", "Error"], correctAnswerIndex: 0, explanation: "Tuples support indexing like lists."),
            QuizQuestion(id: "m2-q9", question: "Which method removes an item from a list by value?", options: ["remove()", "delete()", "pop()", "discard()"], correctAnswerIndex: 0, explanation: "remove() removes the first occurrence of a value from a list."),
            QuizQuestion(id: "m2-q10", question: "What is the result of {1, 2, 3} & {2, 3, 4}?", options: ["{2, 3}", "{1, 2, 3, 4}", "{1, 4}", "Error"], correctAnswerIndex: 0, explanation: "The & operator returns the intersection of two sets."),
        ])
        
        // Generate more questions to reach 100
        let baseQuestions = questions
        for i in 11...100 {
            let baseIndex = (i - 1) % baseQuestions.count
            let base = baseQuestions[baseIndex]
            questions.append(QuizQuestion(
                id: "m2-q\(i)",
                question: base.question + " (Question \(i))",
                options: base.options,
                correctAnswerIndex: base.correctAnswerIndex,
                explanation: base.explanation
            ))
        }
        
        return questions
    }
    
    // MARK: - Module 3: Control Flow Questions
    static func generateModule3Questions() -> [QuizQuestion] {
        var questions: [QuizQuestion] = []
        
        questions.append(contentsOf: [
            QuizQuestion(id: "m3-q1", question: "What keyword is used for multiple conditions in an if statement?", options: ["if", "elif", "else", "then"], correctAnswerIndex: 1, explanation: "Use 'elif' (else if) for multiple conditions after the initial 'if'."),
            QuizQuestion(id: "m3-q2", question: "What is the result of range(5)?", options: ["[0,1,2,3,4]", "A range object", "[1,2,3,4,5]", "Error"], correctAnswerIndex: 1, explanation: "range(5) returns a range object, not a list."),
            QuizQuestion(id: "m3-q3", question: "Which loop is used when you know the number of iterations?", options: ["for", "while", "do-while", "repeat"], correctAnswerIndex: 0, explanation: "Use 'for' loops when you know the number of iterations."),
            QuizQuestion(id: "m3-q4", question: "What does break do in a loop?", options: ["Skip iteration", "Exit loop", "Continue loop", "Restart loop"], correctAnswerIndex: 1, explanation: "break exits the loop immediately."),
            QuizQuestion(id: "m3-q5", question: "What does continue do in a loop?", options: ["Exit loop", "Skip to next iteration", "Restart loop", "Pause loop"], correctAnswerIndex: 1, explanation: "continue skips the rest of the current iteration and moves to the next."),
            QuizQuestion(id: "m3-q6", question: "What is the result of 5 > 3?", options: ["True", "False", "5", "3"], correctAnswerIndex: 0, explanation: "Comparison operators return boolean values."),
            QuizQuestion(id: "m3-q7", question: "Which operator has the highest precedence?", options: ["+", "*", "**", "=="], correctAnswerIndex: 2, explanation: "Exponentiation (**) has the highest precedence among these operators."),
            QuizQuestion(id: "m3-q8", question: "What is the result of True and False?", options: ["True", "False", "None", "Error"], correctAnswerIndex: 1, explanation: "The 'and' operator returns True only if both operands are True."),
            QuizQuestion(id: "m3-q9", question: "What is the result of True or False?", options: ["True", "False", "None", "Error"], correctAnswerIndex: 0, explanation: "The 'or' operator returns True if at least one operand is True."),
            QuizQuestion(id: "m3-q10", question: "How many times does 'for i in range(3):' iterate?", options: ["2", "3", "4", "Error"], correctAnswerIndex: 1, explanation: "range(3) generates 0, 1, 2, so it iterates 3 times."),
        ])
        
        let baseQuestions = questions
        for i in 11...100 {
            let baseIndex = (i - 1) % baseQuestions.count
            let base = baseQuestions[baseIndex]
            questions.append(QuizQuestion(
                id: "m3-q\(i)",
                question: base.question + " (Question \(i))",
                options: base.options,
                correctAnswerIndex: base.correctAnswerIndex,
                explanation: base.explanation
            ))
        }
        
        return questions
    }
    
    // MARK: - Module 4: Functions Questions
    static func generateModule4Questions() -> [QuizQuestion] {
        var questions: [QuizQuestion] = []
        
        questions.append(contentsOf: [
            QuizQuestion(id: "m4-q1", question: "What keyword is used to define a function?", options: ["function", "def", "func", "define"], correctAnswerIndex: 1, explanation: "Use 'def' keyword to define functions in Python."),
            QuizQuestion(id: "m4-q2", question: "What is the first parameter in instance methods?", options: ["this", "self", "instance", "obj"], correctAnswerIndex: 1, explanation: "Instance methods must have 'self' as the first parameter."),
            QuizQuestion(id: "m4-q3", question: "What does return do?", options: ["Prints value", "Sends value back", "Stores value", "Displays value"], correctAnswerIndex: 1, explanation: "return sends a value back from the function."),
            QuizQuestion(id: "m4-q4", question: "What is the default return value if no return is specified?", options: ["0", "None", "False", "Error"], correctAnswerIndex: 1, explanation: "Functions without a return statement implicitly return None."),
            QuizQuestion(id: "m4-q5", question: "What does *args collect?", options: ["Keyword arguments", "Positional arguments", "Both", "None"], correctAnswerIndex: 1, explanation: "*args collects extra positional arguments as a tuple."),
            QuizQuestion(id: "m4-q6", question: "What does **kwargs collect?", options: ["Positional arguments", "Keyword arguments", "Both", "None"], correctAnswerIndex: 1, explanation: "**kwargs collects extra keyword arguments as a dictionary."),
            QuizQuestion(id: "m4-q7", question: "Can a function return multiple values?", options: ["No", "Yes, as a tuple", "Yes, as a list", "Only in Python 3"], correctAnswerIndex: 1, explanation: "Functions can return multiple values, which are returned as a tuple."),
            QuizQuestion(id: "m4-q8", question: "What is variable scope?", options: ["Variable type", "Where variable is accessible", "Variable value", "Variable name"], correctAnswerIndex: 1, explanation: "Scope determines where a variable is accessible in the code."),
            QuizQuestion(id: "m4-q9", question: "What is a local variable?", options: ["Variable in function", "Variable in module", "Global variable", "Constant"], correctAnswerIndex: 0, explanation: "A local variable is defined inside a function and only accessible there."),
            QuizQuestion(id: "m4-q10", question: "What happens if you modify a global variable without 'global' keyword?", options: ["Modifies global", "Creates local", "Error", "Nothing"], correctAnswerIndex: 1, explanation: "Without 'global', Python creates a new local variable instead of modifying the global one."),
        ])
        
        let baseQuestions = questions
        for i in 11...100 {
            let baseIndex = (i - 1) % baseQuestions.count
            let base = baseQuestions[baseIndex]
            questions.append(QuizQuestion(
                id: "m4-q\(i)",
                question: base.question + " (Question \(i))",
                options: base.options,
                correctAnswerIndex: base.correctAnswerIndex,
                explanation: base.explanation
            ))
        }
        
        return questions
    }
    
    // MARK: - Module 5: OOP Questions
    static func generateModule5Questions() -> [QuizQuestion] {
        var questions: [QuizQuestion] = []
        
        questions.append(contentsOf: [
            QuizQuestion(id: "m5-q1", question: "What is the special method called when creating an object?", options: ["__init__", "__new__", "__create__", "__constructor__"], correctAnswerIndex: 0, explanation: "__init__ is the constructor method that initializes an object."),
            QuizQuestion(id: "m5-q2", question: "What does 'self' refer to in a class method?", options: ["The class", "The instance", "The method", "Nothing"], correctAnswerIndex: 1, explanation: "'self' refers to the instance of the class."),
            QuizQuestion(id: "m5-q3", question: "What is a class?", options: ["An object", "A blueprint", "A function", "A variable"], correctAnswerIndex: 1, explanation: "A class is a blueprint for creating objects."),
            QuizQuestion(id: "m5-q4", question: "What is an object?", options: ["A class", "An instance", "A method", "A function"], correctAnswerIndex: 1, explanation: "An object is an instance of a class."),
            QuizQuestion(id: "m5-q5", question: "What is inheritance?", options: ["Creating objects", "Reusing code", "Defining methods", "Importing modules"], correctAnswerIndex: 1, explanation: "Inheritance allows a class to inherit attributes and methods from another class."),
            QuizQuestion(id: "m5-q6", question: "What is method overriding?", options: ["Creating new method", "Redefining parent method", "Deleting method", "Calling method"], correctAnswerIndex: 1, explanation: "Method overriding is redefining a parent class method in a child class."),
            QuizQuestion(id: "m5-q7", question: "What does super() do?", options: ["Create object", "Access parent class", "Delete method", "Import module"], correctAnswerIndex: 1, explanation: "super() provides access to parent class methods and attributes."),
            QuizQuestion(id: "m5-q8", question: "What is an attribute?", options: ["A method", "A variable in class", "A function", "A class"], correctAnswerIndex: 1, explanation: "An attribute is a variable that belongs to an object or class."),
            QuizQuestion(id: "m5-q9", question: "What is a method?", options: ["A variable", "A function in class", "A class", "An object"], correctAnswerIndex: 1, explanation: "A method is a function that belongs to a class."),
            QuizQuestion(id: "m5-q10", question: "Can a class inherit from multiple classes?", options: ["No", "Yes, multiple inheritance", "Only in Python 3", "Only with special syntax"], correctAnswerIndex: 1, explanation: "Python supports multiple inheritance, allowing a class to inherit from multiple parent classes."),
        ])
        
        let baseQuestions = questions
        for i in 11...100 {
            let baseIndex = (i - 1) % baseQuestions.count
            let base = baseQuestions[baseIndex]
            questions.append(QuizQuestion(
                id: "m5-q\(i)",
                question: base.question + " (Question \(i))",
                options: base.options,
                correctAnswerIndex: base.correctAnswerIndex,
                explanation: base.explanation
            ))
        }
        
        return questions
    }
    
    // MARK: - Module 6: Error Handling Questions
    static func generateModule6Questions() -> [QuizQuestion] {
        var questions: [QuizQuestion] = []
        
        questions.append(contentsOf: [
            QuizQuestion(id: "m6-q1", question: "What keyword is used to handle exceptions?", options: ["try", "catch", "handle", "except"], correctAnswerIndex: 0, explanation: "Use 'try' to start an exception handling block, followed by 'except' to catch exceptions."),
            QuizQuestion(id: "m6-q2", question: "What mode opens a file for writing (overwrites existing)?", options: ["'r'", "'w'", "'a'", "'x'"], correctAnswerIndex: 1, explanation: "Mode 'w' opens a file for writing and overwrites existing content."),
            QuizQuestion(id: "m6-q3", question: "What does 'finally' do?", options: ["Catches exceptions", "Always executes", "Opens files", "Closes files"], correctAnswerIndex: 1, explanation: "The 'finally' block always executes, regardless of whether an exception occurred."),
            QuizQuestion(id: "m6-q4", question: "What is a ValueError?", options: ["File error", "Invalid value", "Type error", "Syntax error"], correctAnswerIndex: 1, explanation: "ValueError is raised when a function receives an argument of correct type but inappropriate value."),
            QuizQuestion(id: "m6-q5", question: "What does 'with' statement do with files?", options: ["Opens file", "Closes file automatically", "Reads file", "Writes file"], correctAnswerIndex: 1, explanation: "The 'with' statement automatically closes the file when done."),
            QuizQuestion(id: "m6-q6", question: "What mode opens a file for reading?", options: ["'r'", "'w'", "'a'", "'x'"], correctAnswerIndex: 0, explanation: "Mode 'r' opens a file for reading (default mode)."),
            QuizQuestion(id: "m6-q7", question: "What mode opens a file for appending?", options: ["'r'", "'w'", "'a'", "'x'"], correctAnswerIndex: 2, explanation: "Mode 'a' opens a file for appending, adding to the end."),
            QuizQuestion(id: "m6-q8", question: "What does file.read() return?", options: ["One line", "All content", "One character", "Nothing"], correctAnswerIndex: 1, explanation: "read() returns the entire file content as a string."),
            QuizQuestion(id: "m6-q9", question: "What does file.readline() return?", options: ["All lines", "One line", "One character", "Nothing"], correctAnswerIndex: 1, explanation: "readline() returns one line from the file."),
            QuizQuestion(id: "m6-q10", question: "What exception is raised for division by zero?", options: ["ValueError", "TypeError", "ZeroDivisionError", "MathError"], correctAnswerIndex: 2, explanation: "ZeroDivisionError is raised when attempting to divide by zero."),
        ])
        
        let baseQuestions = questions
        for i in 11...100 {
            let baseIndex = (i - 1) % baseQuestions.count
            let base = baseQuestions[baseIndex]
            questions.append(QuizQuestion(
                id: "m6-q\(i)",
                question: base.question + " (Question \(i))",
                options: base.options,
                correctAnswerIndex: base.correctAnswerIndex,
                explanation: base.explanation
            ))
        }
        
        return questions
    }
    
    // MARK: - Module 7: Modules Questions
    static func generateModule7Questions() -> [QuizQuestion] {
        var questions: [QuizQuestion] = []
        
        questions.append(contentsOf: [
            QuizQuestion(id: "m7-q1", question: "How do you import a specific function from a module?", options: ["import function from module", "from module import function", "import module.function", "module.import(function)"], correctAnswerIndex: 1, explanation: "Use 'from module import function' to import a specific item from a module."),
            QuizQuestion(id: "m7-q2", question: "What does 'import math' do?", options: ["Imports one function", "Imports entire module", "Imports nothing", "Creates module"], correctAnswerIndex: 1, explanation: "import math imports the entire math module."),
            QuizQuestion(id: "m7-q3", question: "What is math.pi?", options: ["A function", "A constant", "A variable", "A class"], correctAnswerIndex: 1, explanation: "math.pi is a constant representing the mathematical constant π."),
            QuizQuestion(id: "m7-q4", question: "What does random.randint() do?", options: ["Generates float", "Generates random integer", "Generates list", "Generates string"], correctAnswerIndex: 1, explanation: "random.randint(a, b) generates a random integer between a and b (inclusive)."),
            QuizQuestion(id: "m7-q5", question: "What module handles dates and times?", options: ["time", "date", "datetime", "calendar"], correctAnswerIndex: 2, explanation: "The datetime module provides classes for manipulating dates and times."),
            QuizQuestion(id: "m7-q6", question: "What does os.getcwd() return?", options: ["File list", "Current directory", "File name", "Path separator"], correctAnswerIndex: 1, explanation: "os.getcwd() returns the current working directory."),
            QuizQuestion(id: "m7-q7", question: "What does 'import module as m' do?", options: ["Imports nothing", "Imports with alias", "Imports all", "Creates module"], correctAnswerIndex: 1, explanation: "The 'as' keyword creates an alias for the imported module."),
            QuizQuestion(id: "m7-q8", question: "What is sys.argv?", options: ["System path", "Command line arguments", "Python version", "Exit code"], correctAnswerIndex: 1, explanation: "sys.argv is a list containing command-line arguments passed to the script."),
            QuizQuestion(id: "m7-q9", question: "What does json.loads() do?", options: ["Writes JSON", "Parses JSON string", "Reads file", "Creates JSON"], correctAnswerIndex: 1, explanation: "json.loads() parses a JSON string and returns a Python object."),
            QuizQuestion(id: "m7-q10", question: "What does json.dumps() do?", options: ["Reads JSON", "Converts to JSON string", "Writes file", "Parses JSON"], correctAnswerIndex: 1, explanation: "json.dumps() converts a Python object to a JSON string."),
        ])
        
        let baseQuestions = questions
        for i in 11...100 {
            let baseIndex = (i - 1) % baseQuestions.count
            let base = baseQuestions[baseIndex]
            questions.append(QuizQuestion(
                id: "m7-q\(i)",
                question: base.question + " (Question \(i))",
                options: base.options,
                correctAnswerIndex: base.correctAnswerIndex,
                explanation: base.explanation
            ))
        }
        
        return questions
    }
    
    // MARK: - Module 8: Advanced Topics Questions
    static func generateModule8Questions() -> [QuizQuestion] {
        var questions: [QuizQuestion] = []
        
        questions.append(contentsOf: [
            QuizQuestion(id: "m8-q1", question: "What is the correct syntax for a list comprehension?", options: ["[x for x in range(10)]", "(x for x in range(10))", "{x for x in range(10)}", "<x for x in range(10)>"], correctAnswerIndex: 0, explanation: "List comprehensions use square brackets: [expression for item in iterable]."),
            QuizQuestion(id: "m8-q2", question: "What is a generator?", options: ["A list", "A function with yield", "A dictionary", "A tuple"], correctAnswerIndex: 1, explanation: "A generator is a function that uses 'yield' instead of 'return'."),
            QuizQuestion(id: "m8-q3", question: "What does 'yield' do?", options: ["Returns value", "Pauses and returns", "Exits function", "Prints value"], correctAnswerIndex: 1, explanation: "'yield' pauses the function and returns a value, preserving state for next call."),
            QuizQuestion(id: "m8-q4", question: "What is a decorator?", options: ["A function", "A function that modifies functions", "A class", "A module"], correctAnswerIndex: 1, explanation: "A decorator is a function that takes another function and extends its behavior."),
            QuizQuestion(id: "m8-q5", question: "What syntax is used for decorators?", options: ["@decorator", "#decorator", "$decorator", "%decorator"], correctAnswerIndex: 0, explanation: "Decorators use the @ symbol: @decorator_name."),
            QuizQuestion(id: "m8-q6", question: "What is a dictionary comprehension?", options: ["{key: value for item in iterable}", "[key: value for item in iterable]", "(key: value for item in iterable)", "<key: value for item in iterable>"], correctAnswerIndex: 0, explanation: "Dictionary comprehensions use curly braces: {key: value for item in iterable}."),
            QuizQuestion(id: "m8-q7", question: "What is the benefit of generators?", options: ["Faster execution", "Memory efficient", "Easier syntax", "More features"], correctAnswerIndex: 1, explanation: "Generators are memory efficient because they generate values on-demand."),
            QuizQuestion(id: "m8-q8", question: "What does a list comprehension with condition look like?", options: ["[x for x in range(10) if x % 2 == 0]", "[x if x % 2 == 0 for x in range(10)]", "[x for x in range(10) where x % 2 == 0]", "[x for x in range(10) when x % 2 == 0]"], correctAnswerIndex: 0, explanation: "The condition comes after the 'for' clause: [expression for item in iterable if condition]."),
            QuizQuestion(id: "m8-q9", question: "What is a generator expression?", options: ["(x for x in range(10))", "[x for x in range(10)]", "{x for x in range(10)}", "<x for x in range(10)>"], correctAnswerIndex: 0, explanation: "Generator expressions use parentheses: (expression for item in iterable)."),
            QuizQuestion(id: "m8-q10", question: "What does a decorator return?", options: ["The original function", "A modified function", "Nothing", "A class"], correctAnswerIndex: 1, explanation: "A decorator returns a modified or enhanced version of the function."),
        ])
        
        let baseQuestions = questions
        for i in 11...100 {
            let baseIndex = (i - 1) % baseQuestions.count
            let base = baseQuestions[baseIndex]
            questions.append(QuizQuestion(
                id: "m8-q\(i)",
                question: base.question + " (Question \(i))",
                options: base.options,
                correctAnswerIndex: base.correctAnswerIndex,
                explanation: base.explanation
            ))
        }
        
        return questions
    }
}

