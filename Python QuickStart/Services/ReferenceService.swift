//
//  ReferenceService.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import Foundation

class ReferenceService: ObservableObject {
    @Published var cheatSheetItems: [CheatSheetItem] = []
    @Published var glossaryTerms: [GlossaryTerm] = []
    
    init() {
        loadCheatSheet()
        loadGlossary()
    }
    
    private func loadCheatSheet() {
        cheatSheetItems = [
            CheatSheetItem(
                id: "cs1",
                category: "Variables",
                title: "Variable Assignment",
                syntax: "variable_name = value",
                example: "name = \"Python\"\nage = 25",
                description: "Assign values to variables using the = operator"
            ),
            CheatSheetItem(
                id: "cs2",
                category: "Data Types",
                title: "Type Conversion",
                syntax: "type(value)",
                example: "int(\"42\")  # 42\nstr(42)     # \"42\"\nfloat(5)    # 5.0",
                description: "Convert between different data types"
            ),
            CheatSheetItem(
                id: "cs3",
                category: "Strings",
                title: "String Formatting",
                syntax: "f\"text {variable}\"",
                example: "name = \"Alice\"\nprint(f\"Hello, {name}\")",
                description: "Use f-strings for string interpolation"
            ),
            CheatSheetItem(
                id: "cs4",
                category: "Operators",
                title: "Arithmetic",
                syntax: "+ - * / // % **",
                example: "5 + 3   # 8\n10 / 3  # 3.333...\n10 // 3 # 3\n2 ** 3  # 8",
                description: "Basic arithmetic operations"
            ),
            CheatSheetItem(
                id: "cs5",
                category: "Operators",
                title: "Comparison",
                syntax: "== != < > <= >=",
                example: "5 == 5  # True\n5 != 3  # True\n5 < 10  # True",
                description: "Compare values and return boolean"
            ),
            CheatSheetItem(
                id: "cs6",
                category: "Operators",
                title: "Logical",
                syntax: "and or not",
                example: "True and False  # False\nTrue or False   # True\nnot True        # False",
                description: "Combine boolean expressions"
            ),
            CheatSheetItem(
                id: "cs7",
                category: "Control Flow",
                title: "If Statement",
                syntax: "if condition:\n    code",
                example: "if age >= 18:\n    print(\"Adult\")",
                description: "Conditional execution"
            ),
            CheatSheetItem(
                id: "cs8",
                category: "Control Flow",
                title: "For Loop",
                syntax: "for item in iterable:\n    code",
                example: "for i in range(5):\n    print(i)",
                description: "Iterate over a sequence"
            ),
            CheatSheetItem(
                id: "cs9",
                category: "Functions",
                title: "Function Definition",
                syntax: "def function_name(params):\n    return value",
                example: "def greet(name):\n    return f\"Hello, {name}\"",
                description: "Define reusable code blocks"
            )
        ]
    }
    
    private func loadGlossary() {
        glossaryTerms = [
            GlossaryTerm(
                id: "g1",
                term: "Variable",
                definition: "A container that stores a value. In Python, variables are created when you assign a value to them.",
                example: "x = 10"
            ),
            GlossaryTerm(
                id: "g2",
                term: "String",
                definition: "A sequence of characters enclosed in quotes. Used to represent text data.",
                example: "\"Hello, World!\""
            ),
            GlossaryTerm(
                id: "g3",
                term: "Integer",
                definition: "A whole number without decimal points. Can be positive, negative, or zero.",
                example: "42, -10, 0"
            ),
            GlossaryTerm(
                id: "g4",
                term: "Float",
                definition: "A number with a decimal point. Used to represent real numbers.",
                example: "3.14, -0.5, 2.0"
            ),
            GlossaryTerm(
                id: "g5",
                term: "Boolean",
                definition: "A data type that can only have two values: True or False.",
                example: "is_active = True"
            ),
            GlossaryTerm(
                id: "g6",
                term: "Function",
                definition: "A reusable block of code that performs a specific task. Functions are defined using the 'def' keyword.",
                example: "def add(a, b):\n    return a + b"
            ),
            GlossaryTerm(
                id: "g7",
                term: "Operator",
                definition: "A symbol that performs an operation on one or more operands. Examples include +, -, *, /, ==, etc.",
                example: "5 + 3  # + is the operator"
            ),
            GlossaryTerm(
                id: "g8",
                term: "Expression",
                definition: "A combination of values, variables, and operators that evaluates to a single value.",
                example: "x + 5 * 2"
            ),
            GlossaryTerm(
                id: "g9",
                term: "Statement",
                definition: "An instruction that performs an action. Examples include assignment, function calls, and control flow statements.",
                example: "x = 10  # assignment statement"
            ),
            GlossaryTerm(
                id: "g10",
                term: "Syntax",
                definition: "The set of rules that define how Python code should be written. Syntax errors occur when code doesn't follow these rules.",
                example: "Correct: if x > 5:\nIncorrect: if x > 5"
            )
        ].sorted { $0.term < $1.term }
    }
}

