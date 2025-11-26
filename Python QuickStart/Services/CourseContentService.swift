//
//  CourseContentService.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import Foundation

class CourseContentService: ObservableObject {
    @Published var modules: [CourseModule] = []
    @Published var exercises: [Exercise] = []
    
    init() {
        loadCourseContent()
    }
    
    private func loadCourseContent() {
        // Create all 8 modules
        modules = [
            createModule1(),
            createModule2(),
            createModule3(),
            createModule4(),
            createModule5(),
            createModule6(),
            createModule7(),
            createModule8()
        ]
        
        // Load all exercises
        exercises = createAllExercises()
    }
    
    // MARK: - Module 1: Language Fundamentals
    private func createModule1() -> CourseModule {
        let lessons = [
            Lesson(
                id: "m1-l1",
                title: "Python Installation and Setup",
                content: """
                Before you can start programming in Python, you need to install it on your computer.
                """,
                sections: [
                    LessonSection(
                        id: "m1-l1-s1",
                        title: "Installation Steps",
                        content: """
                        Installing Python is straightforward, but the process varies slightly by operating system.
                        
                        **For Windows:**
                        1. Visit python.org/downloads
                        2. Download the latest Python 3.x installer
                        3. Run the installer
                        4. **IMPORTANT**: Check "Add Python to PATH" checkbox
                        5. Click "Install Now"
                        6. Verify by opening Command Prompt and typing: `python --version`
                        
                        **For macOS:**
                        1. Python 3 is pre-installed, but may be outdated
                        2. Use Homebrew: `brew install python3`
                        3. Or download from python.org
                        4. Verify: `python3 --version`
                        
                        **For Linux:**
                        1. Most distributions include Python 3
                        2. Install via package manager:
                           - Ubuntu/Debian: `sudo apt install python3`
                           - Fedora: `sudo dnf install python3`
                        3. Verify: `python3 --version`
                        """,
                        codeExamples: [
                            CodeExample(
                                id: "m1-l1-s1-ex1",
                                code: "# Check Python version\nimport sys\nprint(f\"Python version: {sys.version}\")\nprint(f\"Version info: {sys.version_info}\")\n\n# Check if running Python 3\nif sys.version_info.major >= 3:\n    print(\"✓ Python 3 is installed!\")\nelse:\n    print(\"✗ Please install Python 3\")",
                                explanation: "Use sys module to check your Python version and ensure you're running Python 3.",
                                title: "Version Check",
                                output: "Python version: 3.11.0 (main, Oct 24 2022, 00:00:00) [GCC 11.3.0]\nVersion info: sys.version_info(major=3, minor=11, micro=0, releaselevel='final', serial=0)\n✓ Python 3 is installed!"
                            )
                        ],
                        isAdvanced: false,
                        order: 1
                    ),
                    LessonSection(
                        id: "m1-l1-s2",
                        title: "Python Interpreter and Execution Modes",
                        content: """
                        Python is an interpreted language, meaning code is executed line by line by the Python interpreter.
                        
                        **Execution Modes:**
                        
                        1. **Interactive Mode (REPL)**
                           - Read-Eval-Print Loop
                           - Type `python` or `python3` in terminal
                           - Execute code immediately
                           - Great for testing and learning
                           - Exit with `exit()` or `Ctrl+D`
                        
                        2. **Script Files**
                           - Save code in `.py` files
                           - Run with: `python script.py`
                           - Best for production code
                           - Can be executed multiple times
                        
                        3. **Integrated Development Environments (IDEs)**
                           - PyCharm, VS Code, Jupyter Notebook
                           - Provide debugging, autocomplete, and more
                           - Recommended for larger projects
                        """,
                        codeExamples: [
                            CodeExample(
                                id: "m1-l1-s2-ex1",
                                code: "# Your first Python program\n# Save this as hello.py\n\nprint(\"Hello, World!\")\nprint(\"Welcome to Python programming!\")\n\n# Run from terminal:\n# python hello.py\n# or\n# python3 hello.py",
                                explanation: "The simplest Python program. Save this in a file and run it from the terminal.",
                                title: "Hello World Program",
                                output: "Hello, World!\nWelcome to Python programming!"
                            ),
                            CodeExample(
                                id: "m1-l1-s2-ex2",
                                code: "# Interactive mode example\n# Type these in Python REPL:\n\n# >>> 2 + 2\n# 4\n# >>> name = \"Python\"\n# >>> print(f\"Hello, {name}!\")\n# Hello, Python!\n# >>> exit()\n\n# In a script file:\nresult = 2 + 2\nname = \"Python\"\nprint(f\"Result: {result}\")\nprint(f\"Hello, {name}!\")",
                                explanation: "Interactive mode executes immediately. Scripts are saved and run later.",
                                title: "Interactive vs Script",
                                output: "Result: 4\nHello, Python!"
                            )
                        ],
                        isAdvanced: false,
                        order: 2
                    ),
                    LessonSection(
                        id: "m1-l1-s3",
                        title: "Advanced: Virtual Environments",
                        content: """
                        Virtual environments are isolated Python environments that allow you to manage dependencies for different projects separately.
                        
                        **Why Use Virtual Environments?**
                        - Avoid conflicts between project dependencies
                        - Keep system Python clean
                        - Reproducible environments
                        - Easy to share and deploy
                        
                        **Creating a Virtual Environment:**
                        ```bash
                        python -m venv myenv
                        ```
                        
                        **Activating:**
                        - Windows: `myenv\\Scripts\\activate`
                        - macOS/Linux: `source myenv/bin/activate`
                        
                        **Deactivating:**
                        ```bash
                        deactivate
                        ```
                        
                        **Best Practices:**
                        - Create a venv for each project
                        - Use `requirements.txt` to track dependencies
                        - Never commit venv folder to version control
                        """,
                        codeExamples: [
                            CodeExample(
                                id: "m1-l1-s3-ex1",
                                code: "# After creating and activating venv\n# Install packages\n# pip install requests\n\n# Check installed packages\nimport sys\nprint(f\"Python: {sys.executable}\")\nprint(f\"Virtual env active: {hasattr(sys, 'real_prefix') or (hasattr(sys, 'base_prefix') and sys.base_prefix != sys.prefix)}\")\n\n# List installed packages\n# Run in terminal: pip list",
                                explanation: "Check if you're running in a virtual environment and see the Python path.",
                                title: "Virtual Environment Check",
                                output: "Python: /path/to/venv/bin/python\nVirtual env active: True"
                            ),
                            CodeExample(
                                id: "m1-l1-s3-ex2",
                                code: "# requirements.txt example\n# requests==2.28.1\n# numpy==1.23.0\n# pandas==1.5.0\n\n# Install from requirements.txt:\n# pip install -r requirements.txt\n\n# Generate requirements.txt:\n# pip freeze > requirements.txt",
                                explanation: "Use requirements.txt to track and share project dependencies.",
                                title: "Managing Dependencies",
                                output: nil
                            )
                        ],
                        isAdvanced: true,
                        order: 3
                    )
                ],
                codeExamples: [
                    CodeExample(
                        id: "m1-ex1",
                        code: "# Check Python version\nimport sys\nprint(sys.version)\n\n# Simple program\nprint(\"Hello, World!\")",
                        explanation: "The sys module provides system-specific parameters. Use it to check your Python version.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Python can be installed from python.org",
                    "Always check 'Add Python to PATH' during installation",
                    "Python code can run in interactive mode or as script files",
                    "Use python --version to verify installation",
                    "Virtual environments help manage project dependencies"
                ],
                moduleId: "module1"
            ),
            Lesson(
                id: "m1-l2",
                title: "Code Structure and Comments",
                content: """
                Understanding Python's code structure is fundamental to writing clean, readable programs.
                """,
                sections: [
                    LessonSection(
                        id: "m1-l2-s1",
                        title: "Indentation and Code Blocks",
                        content: """
                        Python uses indentation (spaces or tabs) to define code blocks. Unlike languages like C++ or Java that use braces `{}`, Python relies entirely on consistent indentation.
                        
                        **How Indentation Works:**
                        - Indented code belongs to the block above it
                        - Same indentation level = same block
                        - Increased indentation = new nested block
                        - Decreased indentation = end of current block
                        
                        **Indentation Rules:**
                        - Use 4 spaces per indentation level (PEP 8 standard)
                        - Never mix spaces and tabs (use spaces!)
                        - Be consistent throughout your code
                        - Most editors can convert tabs to spaces automatically
                        
                        **Common Indentation Errors:**
                        - `IndentationError`: Inconsistent indentation
                        - Mixing tabs and spaces
                        - Forgetting to indent after colons (`:`)
                        """,
                        codeExamples: [
                            CodeExample(
                                id: "m1-l2-s1-ex1",
                                code: "# Correct indentation\nif True:\n    print(\"This is indented\")\n    print(\"This too\")\n    if True:\n        print(\"Nested block\")\nprint(\"This is not indented - back to outer level\")\n\n# Incorrect (will cause IndentationError):\n# if True:\n# print(\"Missing indentation!\")\n#     print(\"Inconsistent indentation!\")",
                                explanation: "Indentation determines code blocks. All statements at the same indentation level belong to the same block.",
                                title: "Indentation Example",
                                output: "This is indented\nThis too\nNested block\nThis is not indented - back to outer level"
                            ),
                            CodeExample(
                                id: "m1-l2-s1-ex2",
                                code: "# Nested structures\nfor i in range(3):\n    print(f\"Outer loop: {i}\")\n    for j in range(2):\n        print(f\"  Inner loop: {j}\")  # 4 more spaces for nested block\n    print(\"Back to outer level\")\n\n# Function definition\ndef greet(name):\n    message = f\"Hello, {name}!\"\n    return message\n\nresult = greet(\"Python\")\nprint(result)",
                                explanation: "Each level of nesting requires additional indentation.",
                                title: "Nested Blocks",
                                output: "Outer loop: 0\n  Inner loop: 0\n  Inner loop: 1\nBack to outer level\nOuter loop: 1\n  Inner loop: 0\n  Inner loop: 1\nBack to outer level\nOuter loop: 2\n  Inner loop: 0\n  Inner loop: 1\nBack to outer level\nHello, Python!"
                            )
                        ],
                        isAdvanced: false,
                        order: 1
                    ),
                    LessonSection(
                        id: "m1-l2-s2",
                        title: "Comments and Documentation",
                        content: """
                        Comments are essential for documenting your code. They help others (and future you) understand what the code does.
                        
                        **Types of Comments:**
                        
                        1. **Single-line Comments**
                           - Start with `#`
                           - Everything after `#` on that line is ignored
                           - Can be at end of code line or on separate line
                        
                        2. **Multi-line Comments**
                           - Use triple quotes: `\"\"\"` or `'''`
                           - Can span multiple lines
                           - Also used for docstrings (function/class documentation)
                        
                        **Best Practices:**
                        - Write comments that explain **why**, not **what**
                        - Keep comments up-to-date with code changes
                        - Use docstrings for functions and classes
                        - Don't over-comment obvious code
                        """,
                        codeExamples: [
                            CodeExample(
                                id: "m1-l2-s2-ex1",
                                code: "# This is a single-line comment\n\n# Comments can explain complex logic\n# Calculate compound interest with formula: A = P(1 + r/n)^(nt)\nprincipal = 1000\nrate = 0.05  # 5% annual interest\ncompounds = 12  # Monthly compounding\nyears = 10\n\n# Inline comments\nresult = principal * (1 + rate/compounds) ** (compounds * years)  # Final amount\nprint(f\"Final amount: ${result:.2f}\")",
                                explanation: "Use # for single-line comments. They can be on their own line or at the end of a code line.",
                                title: "Single-line Comments",
                                output: "Final amount: $1647.01"
                            ),
                            CodeExample(
                                id: "m1-l2-s2-ex2",
                                code: "\"\"\"\nThis is a multi-line comment.\nIt can span multiple lines.\nUseful for longer explanations.\n\"\"\"\n\n'''\nTriple single quotes also work\nfor multi-line comments.\n'''\n\n# Docstring example (function documentation)\ndef calculate_area(radius):\n    \"\"\"\n    Calculate the area of a circle.\n    \n    Args:\n        radius (float): The radius of the circle\n    \n    Returns:\n        float: The area of the circle\n    \"\"\"\n    import math\n    return math.pi * radius ** 2\n\narea = calculate_area(5)\nprint(f\"Area: {area:.2f}\")",
                                explanation: "Triple quotes create multi-line comments. They're also used for docstrings (function documentation).",
                                title: "Multi-line Comments and Docstrings",
                                output: "Area: 78.54"
                            )
                        ],
                        isAdvanced: false,
                        order: 2
                    ),
                    LessonSection(
                        id: "m1-l2-s3",
                        title: "PEP 8 Style Guide",
                        content: """
                        PEP 8 is Python's official style guide. Following it makes your code more readable and consistent with the Python community.
                        
                        **Key PEP 8 Rules:**
                        
                        **Indentation:**
                        - Use 4 spaces per indentation level
                        - Never use tabs; use spaces
                        
                        **Line Length:**
                        - Maximum 79 characters per line
                        - For longer lines, use parentheses for continuation
                        
                        **Naming Conventions:**
                        - Functions and variables: `snake_case`
                        - Constants: `UPPER_CASE`
                        - Classes: `PascalCase`
                        
                        **Spacing:**
                        - Use blank lines to separate functions and classes
                        - Use spaces around operators: `x = 5 + 3`
                        - No spaces inside parentheses: `func(arg1, arg2)`
                        
                        **Imports:**
                        - One import per line
                        - Group: standard library, third-party, local
                        - Use absolute imports when possible
                        """,
                        codeExamples: [
                            CodeExample(
                                id: "m1-l2-s3-ex1",
                                code: "# PEP 8 compliant code\n\n# Good spacing\nx = 5 + 3\ny = 10 * 2\nresult = x + y\n\n# Function definition\n def calculate_total(items):\n    \"\"\"Calculate total price.\"\"\"\n    total = sum(items)\n    return total\n\n# Class definition\nclass ShoppingCart:\n    \"\"\"Represents a shopping cart.\"\"\"\n    \n    def __init__(self):\n        self.items = []\n    \n    def add_item(self, item):\n        self.items.append(item)\n\n# Constants\nMAX_ITEMS = 100\nDEFAULT_DISCOUNT = 0.1",
                                explanation: "Following PEP 8 makes code more readable and professional.",
                                title: "PEP 8 Examples",
                                output: nil
                            ),
                            CodeExample(
                                id: "m1-l2-s3-ex2",
                                code: "# Imports (PEP 8 style)\n# Standard library\nimport os\nimport sys\nfrom datetime import datetime\n\n# Third-party\n# import requests\n# import numpy as np\n\n# Local\n# from mymodule import myfunction\n\n# Long line continuation\nlong_string = (\n    \"This is a very long string that \"\n    \"spans multiple lines using \"\n    \"parentheses for continuation.\"\n)\n\nprint(long_string)",
                                explanation: "Organize imports: standard library, third-party, then local. One import per line.",
                                title: "Import Organization",
                                output: "This is a very long string that spans multiple lines using parentheses for continuation."
                            )
                        ],
                        isAdvanced: false,
                        order: 3
                    )
                ],
                codeExamples: [
                    CodeExample(
                        id: "m1-ex2",
                        code: "# This is a single-line comment\n\n\"\"\"\nThis is a multi-line comment\nIt can span multiple lines\n\"\"\"\n\n# Code example with indentation\nif True:\n    print(\"This is indented\")\n    print(\"This too\")\nprint(\"This is not indented\")",
                        explanation: "Indentation determines code blocks. All statements at the same indentation level belong to the same block.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Python uses indentation to define code blocks",
                    "Use # for single-line comments",
                    "Use triple quotes for multi-line comments",
                    "Follow PEP 8 style guide for consistency",
                    "Use 4 spaces for indentation (never mix with tabs)"
                ],
                moduleId: "module1"
            ),
            Lesson(
                id: "m1-l3",
                title: "Variables and Basic Data Types",
                content: """
                Variables are containers that store data values. Python is dynamically typed, meaning you don't need to declare variable types.
                """,
                sections: [
                    LessonSection(
                        id: "m1-l3-s1",
                        title: "Basic Data Types",
                        content: """
                        Python has five fundamental data types that form the foundation of all programming:
                        
                        1. **int (Integer)**: Whole numbers without decimal points
                           - Examples: 42, -10, 0, 1000
                           - Can be arbitrarily large (no overflow like in C/Java)
                        
                        2. **float (Floating-Point)**: Numbers with decimal points
                           - Examples: 3.14, -0.5, 2.0, 1.5e10 (scientific notation)
                           - Limited precision (about 15-17 decimal digits)
                        
                        3. **str (String)**: Text data enclosed in quotes
                           - Single quotes: 'Hello'
                           - Double quotes: "World"
                           - Triple quotes: \"\"\"Multi-line strings\"\"\"
                        
                        4. **bool (Boolean)**: Logical values
                           - Only two values: True and False (capitalized!)
                           - Used in conditional statements and comparisons
                        
                        5. **None**: Represents absence of value
                           - Similar to null in other languages
                           - Used to indicate "no value" or "not set"
                        """,
                        codeExamples: [
                            CodeExample(
                                id: "m1-l3-s1-ex1",
                                code: "# Basic data types\nage = 25              # int\nprice = 19.99         # float\nname = \"Alice\"        # str\nis_active = True       # bool\nvalue = None           # NoneType\n\n# Display types\nprint(f\"age is {type(age)}\")        # <class 'int'>\nprint(f\"price is {type(price)}\")    # <class 'float'>\nprint(f\"name is {type(name)}\")      # <class 'str'>\nprint(f\"is_active is {type(is_active)}\")  # <class 'bool'>\nprint(f\"value is {type(value)}\")     # <class 'NoneType'>",
                                explanation: "Python automatically determines the data type based on the assigned value.",
                                title: "Basic Type Examples",
                                output: "age is <class 'int'>\nprice is <class 'float'>\nname is <class 'str'>\nis_active is <class 'bool'>\nvalue is <class 'NoneType'>"
                            ),
                            CodeExample(
                                id: "m1-l3-s1-ex2",
                                code: "# Integer operations\nlarge_number = 10**100  # Very large integer\nprint(f\"Large number: {large_number}\")\n\n# Float precision\nresult = 0.1 + 0.2\nprint(f\"0.1 + 0.2 = {result}\")  # May show precision issues\nprint(f\"Exact: {result == 0.3}\")  # False due to floating point precision",
                                explanation: "Python integers can be arbitrarily large. Floats have precision limitations.",
                                title: "Number Operations",
                                output: "Large number: 10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000\n0.1 + 0.2 = 0.30000000000000004\nExact: False"
                            )
                        ],
                        isAdvanced: false,
                        order: 1
                    ),
                    LessonSection(
                        id: "m1-l3-s2",
                        title: "Variable Naming and Conventions",
                        content: """
                        Following proper naming conventions makes your code readable and maintainable.
                        
                        **Naming Rules:**
                        - Must start with a letter (a-z, A-Z) or underscore (_)
                        - Can contain letters, numbers, and underscores
                        - Cannot use Python keywords (if, for, def, class, etc.)
                        - Case-sensitive: `age`, `Age`, and `AGE` are different variables
                        - No spaces allowed (use underscores: `user_name` not `user name`)
                        
                        **Naming Conventions (PEP 8):**
                        - **snake_case**: For variables and functions (`user_age`, `calculate_total`)
                        - **UPPER_CASE**: For constants (`MAX_SIZE`, `PI`)
                        - **PascalCase**: For classes (`UserAccount`, `DataProcessor`)
                        - **Descriptive names**: Prefer `user_age` over `ua` or `x`
                        
                        **Best Practices:**
                        - Use meaningful names that describe the variable's purpose
                        - Avoid single letters except for loop counters (i, j, k)
                        - Don't use reserved keywords
                        - Be consistent with your naming style
                        """,
                        codeExamples: [
                            CodeExample(
                                id: "m1-l3-s2-ex1",
                                code: "# Good naming examples\nuser_age = 25\nuser_name = \"Alice\"\nis_logged_in = True\nMAX_RETRIES = 3  # Constant\n\n# Bad naming examples\n# ua = 25  # Too short\n# x = \"Alice\"  # Not descriptive\n# a = True  # Unclear meaning\n\n# Case sensitivity\nage = 25\nAge = 30  # Different variable!\nAGE = 35  # Another different variable!\nprint(f\"age={age}, Age={Age}, AGE={AGE}\")",
                                explanation: "Good variable names are descriptive and follow conventions.",
                                title: "Naming Examples",
                                output: "age=25, Age=30, AGE=35"
                            ),
                            CodeExample(
                                id: "m1-l3-s2-ex2",
                                code: "# Check if a word is a Python keyword\nimport keyword\n\n# Test some words\nwords = ['if', 'for', 'def', 'class', 'variable', 'name']\nfor word in words:\n    is_keyword = keyword.iskeyword(word)\n    print(f\"'{word}' is keyword: {is_keyword}\")",
                                explanation: "Use the keyword module to check if a word is a reserved keyword.",
                                title: "Checking Keywords",
                                output: "'if' is keyword: True\n'for' is keyword: True\n'def' is keyword: True\n'class' is keyword: True\n'variable' is keyword: False\n'name' is keyword: False"
                            )
                        ],
                        isAdvanced: false,
                        order: 2
                    ),
                    LessonSection(
                        id: "m1-l3-s3",
                        title: "Type Checking and Conversion",
                        content: """
                        Python provides several ways to check and convert between data types.
                        
                        **Type Checking:**
                        - `type(obj)`: Returns the exact type of an object
                        - `isinstance(obj, type)`: Checks if object is instance of type (preferred)
                        - `isinstance(obj, (type1, type2))`: Checks multiple types at once
                        
                        **Type Conversion:**
                        - `int(x)`: Convert to integer
                        - `float(x)`: Convert to float
                        - `str(x)`: Convert to string
                        - `bool(x)`: Convert to boolean
                        
                        **Important Notes:**
                        - `isinstance()` is preferred over `type()` for type checking
                        - Type conversion can fail if value is incompatible
                        - Boolean conversion: empty values are False, non-empty are True
                        """,
                        codeExamples: [
                            CodeExample(
                                id: "m1-l3-s3-ex1",
                                code: "# Type checking\nvalue = 42\n\n# Using type()\nprint(type(value))           # <class 'int'>\nprint(type(value) == int)     # True\n\n# Using isinstance() (preferred)\nprint(isinstance(value, int))  # True\nprint(isinstance(value, (int, float)))  # True (multiple types)",
                                explanation: "isinstance() is preferred because it handles inheritance correctly.",
                                title: "Type Checking Methods",
                                output: "<class 'int'>\nTrue\nTrue\nTrue"
                            ),
                            CodeExample(
                                id: "m1-l3-s3-ex2",
                                code: "# Type conversion\n# String to number\nnum_str = \"42\"\nnum_int = int(num_str)\nnum_float = float(num_str)\nprint(f\"String '{num_str}' -> int: {num_int}, float: {num_float}\")\n\n# Number to string\nnumber = 123\nnum_as_str = str(number)\nprint(f\"Number {number} -> string: '{num_as_str}'\")\n\n# Boolean conversion\nprint(f\"bool(0) = {bool(0)}\")        # False\nprint(f\"bool(1) = {bool(1)}\")        # True\nprint(f\"bool('') = {bool('')}\")      # False (empty string)\nprint(f\"bool('hello') = {bool('hello')}\")  # True (non-empty)",
                                explanation: "Type conversion functions allow you to convert between different data types.",
                                title: "Type Conversion Examples",
                                output: "String '42' -> int: 42, float: 42.0\nNumber 123 -> string: '123'\nbool(0) = False\nbool(1) = True\nbool('') = False\nbool('hello') = True"
                            )
                        ],
                        isAdvanced: false,
                        order: 3
                    ),
                    LessonSection(
                        id: "m1-l3-s4",
                        title: "Advanced: Type Hints and Annotations",
                        content: """
                        Python 3.5+ introduced type hints (type annotations) to optionally specify variable types. While Python remains dynamically typed, type hints improve code readability and enable static type checking tools.
                        
                        **Basic Type Hints:**
                        - Use `:` after variable name: `name: str = "Alice"`
                        - For function parameters: `def greet(name: str) -> str:`
                        - Return type annotation: `-> return_type`
                        
                        **Benefits:**
                        - Better IDE autocomplete and error detection
                        - Self-documenting code
                        - Can use tools like `mypy` for static type checking
                        - No runtime impact (hints are ignored at runtime)
                        
                        **Common Type Hints:**
                        - `int`, `float`, `str`, `bool`
                        - `List[type]`, `Dict[key_type, value_type]`
                        - `Optional[type]` or `type | None` (Python 3.10+)
                        - `Union[type1, type2]` or `type1 | type2` (Python 3.10+)
                        """,
                        codeExamples: [
                            CodeExample(
                                id: "m1-l3-s4-ex1",
                                code: "# Type hints for variables\nname: str = \"Alice\"\nage: int = 25\nprice: float = 19.99\nis_active: bool = True\n\n# Type hints in functions\ndef calculate_total(price: float, quantity: int) -> float:\n    \"\"\"Calculate total price.\"\"\"\n    return price * quantity\n\n# Using the function\nresult = calculate_total(19.99, 3)\nprint(f\"Total: ${result:.2f}\")",
                                explanation: "Type hints make code more readable and help catch errors early.",
                                title: "Basic Type Hints",
                                output: "Total: $59.97"
                            ),
                            CodeExample(
                                id: "m1-l3-s4-ex2",
                                code: "# Advanced type hints\nfrom typing import Optional, List, Dict\n\n# Optional type (can be None)\ndef find_user(user_id: int) -> Optional[str]:\n    users = {1: \"Alice\", 2: \"Bob\"}\n    return users.get(user_id)\n\n# List and Dict types\ndef process_scores(scores: List[int]) -> Dict[str, float]:\n    return {\n        \"average\": sum(scores) / len(scores),\n        \"max\": max(scores),\n        \"min\": min(scores)\n    }\n\n# Usage\nuser = find_user(1)\nprint(f\"User: {user}\")\n\nstats = process_scores([85, 90, 78, 92])\nprint(f\"Stats: {stats}\")",
                                explanation: "Complex types can be annotated using typing module or built-in types (Python 3.9+).",
                                title: "Advanced Type Hints",
                                output: "User: Alice\nStats: {'average': 86.25, 'max': 92, 'min': 78}"
                            )
                        ],
                        isAdvanced: true,
                        order: 4
                    )
                ],
                codeExamples: [
                    CodeExample(
                        id: "m1-ex3",
                        code: "# Variable assignment\nage = 25              # int\nprice = 19.99         # float\nname = \"Alice\"        # str\nis_active = True       # bool\nvalue = None           # NoneType\n\n# Type checking\nprint(type(age))       # <class 'int'>\nprint(isinstance(price, float))  # True",
                        explanation: "Python automatically determines the data type based on the assigned value.",
                        title: nil,
                        output: nil
                    ),
                    CodeExample(
                        id: "m1-ex4",
                        code: "# String operations\nfirst_name = \"John\"\nlast_name = \"Doe\"\nfull_name = first_name + \" \" + last_name\nprint(full_name)  # John Doe\n\n# Type conversion\nnumber_str = \"42\"\nnumber = int(number_str)  # Convert string to int",
                        explanation: "Strings can be concatenated with +. Use type conversion functions like int(), float(), str() to convert between types.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Python has 5 basic data types: int, float, str, bool, None",
                    "Variables don't require type declaration",
                    "Use descriptive variable names following naming conventions",
                    "Use type() or isinstance() to check variable types",
                    "Type hints (Python 3.5+) allow optional type annotations for better code quality"
                ],
                moduleId: "module1"
            )
        ]
        
        return CourseModule(
            id: "module1",
            title: "Language Fundamentals",
            description: "Installation, code structure, comments, variables and fundamental data types (int, float, str, bool)",
            icon: "1.circle.fill",
            lessons: lessons
        )
    }
    
    // MARK: - Module 2: Essential Data Structures
    private func createModule2() -> CourseModule {
        let lessons = [
            Lesson(
                id: "m2-l1",
                title: "Lists (list)",
                content: """
                Lists are ordered, mutable collections of items. They are one of Python's most versatile data structures.
                
                **Creating Lists:**
                - Empty list: `[]` or `list()`
                - With items: `[1, 2, 3]` or `[\"a\", \"b\", \"c\"]`
                - Mixed types: `[1, \"hello\", 3.14, True]`
                
                **List Operations:**
                - **Access**: Use index `list[0]` (0-based indexing)
                - **Slicing**: `list[start:end:step]`
                - **Modify**: `list[index] = value`
                - **Add**: `list.append(item)` or `list.insert(index, item)`
                - **Remove**: `list.remove(item)` or `del list[index]`
                - **Length**: `len(list)`
                
                **List Methods:**
                - `append()`, `extend()`, `insert()`
                - `remove()`, `pop()`, `clear()`
                - `index()`, `count()`, `sort()`, `reverse()`
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m2-ex1",
                        code: "# Creating lists\nnumbers = [1, 2, 3, 4, 5]\nfruits = [\"apple\", \"banana\", \"orange\"]\nmixed = [1, \"hello\", 3.14, True]\n\n# Accessing elements\nprint(numbers[0])      # 1 (first element)\nprint(numbers[-1])     # 5 (last element)\nprint(numbers[1:4])    # [2, 3, 4] (slicing)\n\n# Modifying lists\nnumbers.append(6)      # Add to end\nnumbers.insert(0, 0)   # Insert at index 0\nnumbers.remove(3)      # Remove first occurrence of 3",
                        explanation: "Lists are mutable, meaning you can change their contents after creation.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Lists are ordered, mutable collections",
                    "Use square brackets [] to create lists",
                    "Lists support indexing, slicing, and various methods",
                    "Lists can contain items of different types"
                ],
                moduleId: "module2"
            ),
            Lesson(
                id: "m2-l2",
                title: "Tuples (tuple)",
                content: """
                Tuples are ordered, immutable collections of items. Once created, their contents cannot be changed.
                
                **Creating Tuples:**
                - Empty tuple: `()` or `tuple()`
                - With items: `(1, 2, 3)` or `(\"a\", \"b\", \"c\")`
                - Single item: `(42,)` (note the comma!)
                - Without parentheses: `1, 2, 3` (also a tuple)
                
                **Tuple Operations:**
                - **Access**: Use index `tuple[0]` (same as lists)
                - **Slicing**: `tuple[start:end]`
                - **Cannot modify**: Tuples are immutable
                - **Unpacking**: `a, b, c = tuple`
                
                **When to Use Tuples:**
                - When data shouldn't change (coordinates, RGB colors)
                - As dictionary keys (lists cannot be keys)
                - For multiple return values from functions
                - When you need a fixed sequence
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m2-ex2",
                        code: "# Creating tuples\ncoordinates = (10, 20)\ncolors = (\"red\", \"green\", \"blue\")\nsingle = (42,)  # Note the comma\n\n# Accessing elements\nprint(coordinates[0])  # 10\nprint(colors[-1])      # \"blue\"\n\n# Tuple unpacking\nx, y = coordinates\nprint(f\"x: {x}, y: {y}\")  # x: 10, y: 20\n\n# Tuples are immutable\n# coordinates[0] = 5  # This would cause an error!",
                        explanation: "Tuples are immutable, making them useful for fixed data that shouldn't change.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Tuples are ordered, immutable collections",
                    "Use parentheses () to create tuples",
                    "Tuples cannot be modified after creation",
                    "Use tuples for fixed sequences and as dictionary keys"
                ],
                moduleId: "module2"
            ),
            Lesson(
                id: "m2-l3",
                title: "Dictionaries (dict)",
                content: """
                Dictionaries are unordered collections of key-value pairs. They are extremely useful for storing and retrieving data by keys.
                
                **Creating Dictionaries:**
                - Empty dict: `{}` or `dict()`
                - With items: `{\"name\": \"Alice\", \"age\": 25}`
                - Using dict(): `dict(name=\"Alice\", age=25)`
                
                **Dictionary Operations:**
                - **Access**: `dict[key]` or `dict.get(key, default)`
                - **Modify**: `dict[key] = value`
                - **Add**: `dict[new_key] = value`
                - **Remove**: `del dict[key]` or `dict.pop(key)`
                - **Keys**: `dict.keys()`
                - **Values**: `dict.values()`
                - **Items**: `dict.items()` (returns key-value pairs)
                
                **Dictionary Methods:**
                - `get()`, `pop()`, `update()`, `clear()`
                - `keys()`, `values()`, `items()`
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m2-ex3",
                        code: "# Creating dictionaries\nperson = {\n    \"name\": \"Alice\",\n    \"age\": 25,\n    \"city\": \"Paris\"\n}\n\n# Accessing values\nprint(person[\"name\"])        # Alice\nprint(person.get(\"age\"))     # 25\nprint(person.get(\"email\", \"N/A\"))  # N/A (default if key not found)\n\n# Modifying dictionaries\nperson[\"age\"] = 26\nperson[\"email\"] = \"alice@example.com\"\n\n# Iterating over dictionaries\nfor key, value in person.items():\n    print(f\"{key}: {value}\")",
                        explanation: "Dictionaries provide fast lookup by key and are perfect for structured data.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Dictionaries store key-value pairs",
                    "Keys must be immutable (strings, numbers, tuples)",
                    "Use square brackets [] to access values by key",
                    "Dictionaries are unordered (Python 3.7+ maintains insertion order)"
                ],
                moduleId: "module2"
            ),
            Lesson(
                id: "m2-l4",
                title: "Sets (set)",
                content: """
                Sets are unordered collections of unique elements. They are useful for membership testing and eliminating duplicates.
                
                **Creating Sets:**
                - Empty set: `set()` (not `{}` - that's a dict!)
                - With items: `{1, 2, 3}` or `{\"a\", \"b\", \"c\"}`
                - From list: `set([1, 2, 2, 3])` → `{1, 2, 3}`
                
                **Set Operations:**
                - **Add**: `set.add(item)`
                - **Remove**: `set.remove(item)` or `set.discard(item)`
                - **Membership**: `item in set`
                - **Union**: `set1 | set2` or `set1.union(set2)`
                - **Intersection**: `set1 & set2` or `set1.intersection(set2)`
                - **Difference**: `set1 - set2` or `set1.difference(set2)`
                
                **Set Characteristics:**
                - No duplicate elements
                - Unordered (no indexing)
                - Mutable (can add/remove items)
                - Elements must be hashable (immutable)
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m2-ex4",
                        code: "# Creating sets\nnumbers = {1, 2, 3, 4, 5}\nfruits = {\"apple\", \"banana\", \"orange\"}\n\n# Adding and removing\nnumbers.add(6)\nnumbers.remove(3)\n\n# Set operations\nset1 = {1, 2, 3, 4}\nset2 = {3, 4, 5, 6}\n\nprint(set1 | set2)   # Union: {1, 2, 3, 4, 5, 6}\nprint(set1 & set2)   # Intersection: {3, 4}\nprint(set1 - set2)   # Difference: {1, 2}\n\n# Removing duplicates from list\nnumbers_list = [1, 2, 2, 3, 3, 4]\nunique = set(numbers_list)  # {1, 2, 3, 4}",
                        explanation: "Sets are perfect for membership testing and eliminating duplicates.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Sets store unique, unordered elements",
                    "Use curly braces {} to create sets",
                    "Sets are great for membership testing and set operations",
                    "Use sets to remove duplicates from lists"
                ],
                moduleId: "module2"
            )
        ]
        
        return CourseModule(
            id: "module2",
            title: "Essential Data Structures",
            description: "Study of the four built-in collections: Lists (list), Tuples (tuple), Dictionaries (dict) and Sets (set). Operations and mutability.",
            icon: "2.circle.fill",
            lessons: lessons
        )
    }
    
    // MARK: - Module 3: Control Flow and Logic
    private func createModule3() -> CourseModule {
        let lessons = [
            Lesson(
                id: "m3-l1",
                title: "Conditional Statements (if, elif, else)",
                content: """
                Conditional statements allow your program to make decisions based on conditions.
                
                **Basic Syntax:**
                ```python
                if condition:
                    # code block
                elif another_condition:
                    # code block
                else:
                    # code block
                ```
                
                **Comparison Operators:**
                - `==` Equal to
                - `!=` Not equal to
                - `<` Less than
                - `>` Greater than
                - `<=` Less than or equal to
                - `>=` Greater than or equal to
                
                **Logical Operators:**
                - `and` - Both conditions must be True
                - `or` - At least one condition must be True
                - `not` - Reverses the boolean value
                
                **Truthiness:**
                In Python, values are considered "truthy" or "falsy":
                - Falsy: `False`, `None`, `0`, `""`, `[]`, `{}`, `set()`
                - Everything else is truthy
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m3-ex1",
                        code: "# Basic if statement\nage = 18\n\nif age >= 18:\n    print(\"You are an adult\")\nelse:\n    print(\"You are a minor\")\n\n# Multiple conditions\nscore = 85\n\nif score >= 90:\n    grade = 'A'\nelif score >= 80:\n    grade = 'B'\nelif score >= 70:\n    grade = 'C'\nelse:\n    grade = 'F'\n\nprint(f\"Grade: {grade}\")",
                        explanation: "Use elif for multiple conditions. Only the first True condition executes.",
                        title: nil,
                        output: nil
                    ),
                    CodeExample(
                        id: "m3-ex2",
                        code: "# Logical operators\nage = 25\nhas_license = True\n\nif age >= 18 and has_license:\n    print(\"You can drive\")\n\nif age < 18 or age > 65:\n    print(\"Special considerations apply\")\n\n# Truthiness\nname = \"\"\nif not name:\n    print(\"Name is empty\")",
                        explanation: "Logical operators combine conditions. Python's truthiness makes code more concise.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Use if/elif/else for conditional execution",
                    "Indentation defines code blocks in Python",
                    "Use and, or, not to combine conditions",
                    "Python values are truthy or falsy"
                ],
                moduleId: "module3"
            ),
            Lesson(
                id: "m3-l2",
                title: "For Loops",
                content: """
                For loops iterate over sequences (lists, tuples, strings, etc.) or use range() for numeric loops.
                
                **Basic Syntax:**
                ```python
                for item in sequence:
                    # code block
                ```
                
                **Range Function:**
                - `range(stop)` - 0 to stop-1
                - `range(start, stop)` - start to stop-1
                - `range(start, stop, step)` - with step size
                
                **Loop Control:**
                - `break` - Exit the loop immediately
                - `continue` - Skip to next iteration
                - `else` - Executes if loop completes normally (no break)
                
                **Enumerate:**
                Use `enumerate()` to get both index and value when iterating.
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m3-ex3",
                        code: "# Iterating over a list\nfruits = [\"apple\", \"banana\", \"orange\"]\nfor fruit in fruits:\n    print(fruit)\n\n# Using range\nfor i in range(5):\n    print(i)  # 0, 1, 2, 3, 4\n\nfor i in range(1, 6):\n    print(i)  # 1, 2, 3, 4, 5\n\nfor i in range(0, 10, 2):\n    print(i)  # 0, 2, 4, 6, 8",
                        explanation: "Range generates numbers. Use it when you need numeric iteration.",
                        title: nil,
                        output: nil
                    ),
                    CodeExample(
                        id: "m3-ex4",
                        code: "# Using enumerate\nfruits = [\"apple\", \"banana\", \"orange\"]\nfor index, fruit in enumerate(fruits):\n    print(f\"{index}: {fruit}\")\n\n# Loop control\nfor i in range(10):\n    if i == 3:\n        continue  # Skip 3\n    if i == 7:\n        break     # Exit at 7\n    print(i)  # 0, 1, 2, 4, 5, 6",
                        explanation: "Enumerate provides index and value. Use break and continue to control loop flow.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "For loops iterate over sequences",
                    "Use range() for numeric iteration",
                    "Break exits the loop, continue skips to next iteration",
                    "Enumerate provides both index and value"
                ],
                moduleId: "module3"
            ),
            Lesson(
                id: "m3-l3",
                title: "While Loops",
                content: """
                While loops repeat code as long as a condition is True.
                
                **Basic Syntax:**
                ```python
                while condition:
                    # code block
                ```
                
                **Important Considerations:**
                - Ensure the condition eventually becomes False (avoid infinite loops)
                - Update variables in the loop that affect the condition
                - Use `break` to exit when needed
                
                **Common Patterns:**
                - Counter-based loops
                - User input validation
                - Processing until a condition is met
                
                **While vs For:**
                - Use `for` when you know the number of iterations
                - Use `while` when iteration depends on a condition
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m3-ex5",
                        code: "# Counter-based while loop\ncount = 0\nwhile count < 5:\n    print(count)\n    count += 1  # Important: update the counter!\n\n# Processing until condition\nnumber = 1\nwhile number < 100:\n    print(number)\n    number *= 2  # Double the number\n\n# With break\nwhile True:\n    user_input = input(\"Enter 'quit' to exit: \")\n    if user_input == 'quit':\n        break\n    print(f\"You entered: {user_input}\")",
                        explanation: "Always update variables that affect the while condition to avoid infinite loops.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "While loops repeat while condition is True",
                    "Always update variables affecting the condition",
                    "Use break to exit when needed",
                    "Be careful to avoid infinite loops"
                ],
                moduleId: "module3"
            )
        ]
        
        return CourseModule(
            id: "module3",
            title: "Control Flow and Logic",
            description: "Master conditions (if, elif, else) and loops (for, while) to control program execution",
            icon: "3.circle.fill",
            lessons: lessons
        )
    }
    
    // MARK: - Module 4: Functions and Modularity
    private func createModule4() -> CourseModule {
        let lessons = [
            Lesson(
                id: "m4-l1",
                title: "Defining and Calling Functions",
                content: """
                Functions are reusable blocks of code that perform specific tasks. They help organize code and avoid repetition.
                
                **Function Definition:**
                ```python
                def function_name(parameters):
                    # code block
                    return value  # optional
                ```
                
                **Function Call:**
                ```python
                result = function_name(arguments)
                ```
                
                **Key Concepts:**
                - `def` keyword defines a function
                - Parameters are variables in the function definition
                - Arguments are values passed when calling the function
                - `return` sends a value back (optional)
                - Functions without return implicitly return `None`
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m4-ex1",
                        code: "# Simple function\ndef greet(name):\n    return f\"Hello, {name}!\"\n\n# Calling the function\nmessage = greet(\"Alice\")\nprint(message)  # Hello, Alice!\n\n# Function without return\ndef print_greeting(name):\n    print(f\"Hello, {name}!\")\n    # No return statement, returns None\n\nresult = print_greeting(\"Bob\")\nprint(result)  # None",
                        explanation: "Functions can return values or perform actions. Use return to send data back.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Use def to define functions",
                    "Functions can take parameters and return values",
                    "Call functions with function_name(arguments)",
                    "Functions without return implicitly return None"
                ],
                moduleId: "module4"
            ),
            Lesson(
                id: "m4-l2",
                title: "Function Arguments",
                content: """
                Python functions support different types of arguments for flexibility.
                
                **Types of Arguments:**
                1. **Positional arguments**: Passed in order
                2. **Keyword arguments**: Passed by name
                3. **Default arguments**: Have default values
                4. **Variable-length arguments**: `*args` and `**kwargs`
                
                **Argument Rules:**
                - Positional arguments must come before keyword arguments
                - Default arguments must come after non-default arguments
                - `*args` collects extra positional arguments as tuple
                - `**kwargs` collects extra keyword arguments as dictionary
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m4-ex2",
                        code: "# Default arguments\ndef greet(name, greeting=\"Hello\"):\n    return f\"{greeting}, {name}!\"\n\nprint(greet(\"Alice\"))           # Hello, Alice!\nprint(greet(\"Bob\", \"Hi\"))        # Hi, Bob!\nprint(greet(greeting=\"Hey\", name=\"Charlie\"))  # Keyword arguments\n\n# Variable-length arguments\ndef sum_numbers(*args):\n    total = 0\n    for num in args:\n        total += num\n    return total\n\nprint(sum_numbers(1, 2, 3, 4))  # 10\n\n# Keyword arguments\ndef create_profile(**kwargs):\n    for key, value in kwargs.items():\n        print(f\"{key}: {value}\")\n\ncreate_profile(name=\"Alice\", age=25, city=\"Paris\")",
                        explanation: "Default arguments provide flexibility. *args and **kwargs handle variable numbers of arguments.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Functions can have default argument values",
                    "Use keyword arguments for clarity",
                    "*args collects positional arguments as tuple",
                    "**kwargs collects keyword arguments as dictionary"
                ],
                moduleId: "module4"
            ),
            Lesson(
                id: "m4-l3",
                title: "Return Values and Scope",
                content: """
                Understanding return values and variable scope is crucial for writing effective functions.
                
                **Return Values:**
                - Functions can return single values, multiple values (as tuple), or nothing (None)
                - `return` immediately exits the function
                - Multiple return statements are allowed (first one executed exits)
                
                **Variable Scope:**
                - **Local scope**: Variables inside a function
                - **Global scope**: Variables at module level
                - **Enclosing scope**: Variables in outer functions (for nested functions)
                
                **Global Keyword:**
                Use `global` to modify global variables inside a function (generally avoid this).
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m4-ex3",
                        code: "# Single return value\ndef add(a, b):\n    return a + b\n\n# Multiple return values (as tuple)\ndef get_name_age():\n    return \"Alice\", 25\n\nname, age = get_name_age()  # Tuple unpacking\n\n# Scope example\nx = 10  # Global variable\n\ndef my_function():\n    x = 20  # Local variable (shadows global)\n    print(x)  # 20\n\nmy_function()\nprint(x)  # 10 (global unchanged)\n\n# Using global (avoid if possible)\ndef modify_global():\n    global x\n    x = 30  # Modifies global x\n\nmodify_global()\nprint(x)  # 30",
                        explanation: "Return can send back values. Variables have scope - local variables don't affect global ones.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Functions can return single or multiple values",
                    "Return immediately exits the function",
                    "Variables have scope (local vs global)",
                    "Avoid using global keyword when possible"
                ],
                moduleId: "module4"
            )
        ]
        
        return CourseModule(
            id: "module4",
            title: "Functions and Modularity",
            description: "Define and call functions. Handle arguments, return values, and understand variable scope",
            icon: "4.circle.fill",
            lessons: lessons
        )
    }
    
    // MARK: - Module 5: Object-Oriented Programming
    private func createModule5() -> CourseModule {
        let lessons = [
            Lesson(
                id: "m5-l1",
                title: "Classes and Objects",
                content: """
                Object-Oriented Programming (OOP) organizes code into classes and objects.
                
                **Key Concepts:**
                - **Class**: Blueprint for creating objects
                - **Object**: Instance of a class
                - **Attribute**: Variable belonging to an object
                - **Method**: Function belonging to an object
                
                **Class Definition:**
                ```python
                class ClassName:
                    def __init__(self, parameters):
                        # Constructor
                        self.attribute = value
                    
                    def method(self):
                        # Method definition
                        pass
                ```
                
                **Creating Objects:**
                ```python
                object = ClassName(arguments)
                ```
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m5-ex1",
                        code: "# Defining a class\nclass Dog:\n    def __init__(self, name, age):\n        self.name = name\n        self.age = age\n    \n    def bark(self):\n        return f\"{self.name} says Woof!\"\n    \n    def get_info(self):\n        return f\"{self.name} is {self.age} years old\"\n\n# Creating objects\nmy_dog = Dog(\"Buddy\", 3)\nprint(my_dog.bark())      # Buddy says Woof!\nprint(my_dog.get_info()) # Buddy is 3 years old",
                        explanation: "Classes define structure. Objects are instances with their own attributes and methods.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Classes are blueprints for objects",
                    "__init__ is the constructor method",
                    "self refers to the instance",
                    "Objects have attributes and methods"
                ],
                moduleId: "module5"
            ),
            Lesson(
                id: "m5-l2",
                title: "Attributes and Methods",
                content: """
                Understanding attributes and methods is essential for OOP.
                
                **Instance Attributes:**
                - Defined in `__init__` with `self.attribute`
                - Unique to each object instance
                - Accessed with `object.attribute`
                
                **Class Attributes:**
                - Defined at class level (outside methods)
                - Shared by all instances
                - Accessed with `ClassName.attribute` or `object.attribute`
                
                **Instance Methods:**
                - Must have `self` as first parameter
                - Can access and modify instance attributes
                - Called with `object.method()`
                
                **Special Methods:**
                - `__init__`: Constructor
                - `__str__`: String representation
                - `__repr__`: Developer representation
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m5-ex2",
                        code: "class Circle:\n    # Class attribute\n    pi = 3.14159\n    \n    def __init__(self, radius):\n        # Instance attributes\n        self.radius = radius\n    \n    def area(self):\n        return Circle.pi * self.radius ** 2\n    \n    def __str__(self):\n        return f\"Circle with radius {self.radius}\"\n\ncircle1 = Circle(5)\ncircle2 = Circle(10)\n\nprint(circle1.area())  # 78.54\nprint(circle2.area())  # 314.16\nprint(circle1)         # Circle with radius 5",
                        explanation: "Instance attributes are unique per object. Class attributes are shared. Methods operate on instance data.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Instance attributes are unique to each object",
                    "Class attributes are shared by all instances",
                    "Methods must have self as first parameter",
                    "Special methods like __str__ customize object behavior"
                ],
                moduleId: "module5"
            ),
            Lesson(
                id: "m5-l3",
                title: "Inheritance",
                content: """
                Inheritance allows a class to inherit attributes and methods from another class.
                
                **Basic Inheritance:**
                ```python
                class ChildClass(ParentClass):
                    # Additional attributes and methods
                    pass
                ```
                
                **Key Concepts:**
                - **Parent/Super class**: The class being inherited from
                - **Child/Sub class**: The class that inherits
                - **Method Overriding**: Child class redefines parent method
                - **super()**: Access parent class methods
                
                **Benefits:**
                - Code reuse
                - Logical organization
                - Polymorphism (different classes, same interface)
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m5-ex3",
                        code: "# Parent class\nclass Animal:\n    def __init__(self, name):\n        self.name = name\n    \n    def speak(self):\n        return \"Some sound\"\n\n# Child class\nclass Dog(Animal):\n    def speak(self):\n        return f\"{self.name} says Woof!\"\n\nclass Cat(Animal):\n    def speak(self):\n        return f\"{self.name} says Meow!\"\n\n# Using inheritance\ndog = Dog(\"Buddy\")\ncat = Cat(\"Whiskers\")\n\nprint(dog.speak())  # Buddy says Woof!\nprint(cat.speak())  # Whiskers says Meow!\n\n# Using super()\nclass Puppy(Dog):\n    def __init__(self, name, age):\n        super().__init__(name)  # Call parent constructor\n        self.age = age",
                        explanation: "Inheritance allows code reuse. Child classes can override parent methods and use super() to access parent functionality.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Inheritance allows classes to inherit from parent classes",
                    "Child classes can override parent methods",
                    "Use super() to access parent class methods",
                    "Inheritance enables code reuse and polymorphism"
                ],
                moduleId: "module5"
            )
        ]
        
        return CourseModule(
            id: "module5",
            title: "Object-Oriented Programming",
            description: "OOP concepts: classes, objects, constructor (__init__), methods, attributes. Introduction to inheritance principles",
            icon: "5.circle.fill",
            lessons: lessons
        )
    }
    
    // MARK: - Module 6: Error Handling and Files
    private func createModule6() -> CourseModule {
        let lessons = [
            Lesson(
                id: "m6-l1",
                title: "Exception Handling (try, except, finally)",
                content: """
                Exception handling allows your program to gracefully handle errors and unexpected situations.
                
                **Basic Syntax:**
                ```python
                try:
                    # Code that might raise an exception
                except ExceptionType:
                    # Handle the exception
                finally:
                    # Always executes
                ```
                
                **Common Exception Types:**
                - `ValueError`: Invalid value
                - `TypeError`: Wrong type
                - `IndexError`: Index out of range
                - `KeyError`: Dictionary key not found
                - `FileNotFoundError`: File doesn't exist
                - `ZeroDivisionError`: Division by zero
                
                **Best Practices:**
                - Be specific with exception types
                - Don't catch all exceptions blindly
                - Use finally for cleanup code
                - Raise exceptions when appropriate
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m6-ex1",
                        code: "# Basic exception handling\ntry:\n    number = int(input(\"Enter a number: \"))\n    result = 10 / number\n    print(f\"Result: {result}\")\nexcept ValueError:\n    print(\"Invalid input! Please enter a number.\")\nexcept ZeroDivisionError:\n    print(\"Cannot divide by zero!\")\nexcept Exception as e:\n    print(f\"An error occurred: {e}\")\nfinally:\n    print(\"This always executes\")\n\n# Raising exceptions\ndef divide(a, b):\n    if b == 0:\n        raise ValueError(\"Cannot divide by zero\")\n    return a / b",
                        explanation: "Try/except handles errors gracefully. Use specific exception types and raise exceptions when needed.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Use try/except to handle exceptions",
                    "Be specific with exception types",
                    "Finally block always executes",
                    "Raise exceptions for invalid conditions"
                ],
                moduleId: "module6"
            ),
            Lesson(
                id: "m6-l2",
                title: "File Input/Output",
                content: """
                Python provides built-in functions for reading and writing files.
                
                **Opening Files:**
                ```python
                file = open(\"filename.txt\", \"mode\")
                ```
                
                **File Modes:**
                - `\"r\"`: Read (default)
                - `\"w\"`: Write (overwrites existing file)
                - `\"a\"`: Append (adds to end)
                - `\"x\"`: Exclusive creation (fails if exists)
                - `\"b\"`: Binary mode (e.g., \"rb\", \"wb\")
                - `\"t\"`: Text mode (default)
                
                **Reading Files:**
                - `read()`: Read entire file
                - `readline()`: Read one line
                - `readlines()`: Read all lines as list
                
                **Writing Files:**
                - `write()`: Write string
                - `writelines()`: Write list of strings
                
                **Context Manager (Recommended):**
                Use `with` statement for automatic file closing.
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m6-ex2",
                        code: "# Writing to a file\nwith open('data.txt', 'w') as file:\n    file.write('Hello, World!\\n')\n    file.write('Python is great!')\n\n# Reading from a file\nwith open('data.txt', 'r') as file:\n    content = file.read()\n    print(content)\n\n# Reading line by line\nwith open('data.txt', 'r') as file:\n    for line in file:\n        print(line.strip())  # strip() removes newline\n\n# Appending to a file\nwith open('data.txt', 'a') as file:\n    file.write('\\nAppended text')",
                        explanation: "Use 'with' statement for automatic file closing. Different modes allow reading, writing, and appending.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Use open() to open files with appropriate mode",
                    "Always close files (use 'with' statement)",
                    "Read methods: read(), readline(), readlines()",
                    "Write methods: write(), writelines()"
                ],
                moduleId: "module6"
            )
        ]
        
        return CourseModule(
            id: "module6",
            title: "Error Handling and Files",
            description: "Learn to handle errors with try, except, finally blocks. Read and write data in text files",
            icon: "6.circle.fill",
            lessons: lessons
        )
    }
    
    // MARK: - Module 7: Modules and Standard Library
    private func createModule7() -> CourseModule {
        let lessons = [
            Lesson(
                id: "m7-l1",
                title: "Import and From Statements",
                content: """
                Python's import system allows you to use code from other modules and libraries.
                
                **Import Methods:**
                1. `import module_name` - Import entire module
                2. `from module_name import function` - Import specific item
                3. `from module_name import *` - Import all (not recommended)
                4. `import module_name as alias` - Import with alias
                
                **Creating Your Own Modules:**
                - Save code in a `.py` file
                - Import it using the filename (without .py)
                - Use `if __name__ == \"__main__\":` for module testing
                
                **Module Search Path:**
                Python searches for modules in:
                1. Current directory
                2. Directories in PYTHONPATH
                3. Standard library directories
                4. Site-packages directory
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m7-ex1",
                        code: "# Import entire module\nimport math\nprint(math.pi)  # 3.14159...\nprint(math.sqrt(16))  # 4.0\n\n# Import specific items\nfrom math import pi, sqrt\nprint(pi)\nprint(sqrt(25))\n\n# Import with alias\nimport math as m\nprint(m.pi)\n\n# Creating your own module\n# Save as my_module.py:\n# def greet(name):\n#     return f\"Hello, {name}!\"\n\n# Then import:\n# import my_module\n# print(my_module.greet(\"Alice\"))",
                        explanation: "Import allows code reuse. Use specific imports to avoid namespace pollution.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Use import to access modules and libraries",
                    "Import specific items with 'from module import item'",
                    "Use aliases to shorten long module names",
                    "Create your own modules by saving code in .py files"
                ],
                moduleId: "module7"
            ),
            Lesson(
                id: "m7-l2",
                title: "Standard Library Modules",
                content: """
                Python comes with a rich standard library. Here are some essential modules:
                
                **math**: Mathematical functions
                - `math.sqrt()`, `math.pow()`, `math.pi`, `math.e`
                
                **os**: Operating system interface
                - `os.getcwd()`, `os.listdir()`, `os.path.join()`
                
                **sys**: System-specific parameters
                - `sys.argv`, `sys.path`, `sys.exit()`
                
                **datetime**: Date and time handling
                - `datetime.now()`, `datetime.timedelta()`
                
                **random**: Random number generation
                - `random.randint()`, `random.choice()`, `random.shuffle()`
                
                **json**: JSON data handling
                - `json.loads()`, `json.dumps()`
                
                **collections**: Specialized container types
                - `collections.Counter`, `collections.defaultdict`
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m7-ex2",
                        code: "# math module\nimport math\nprint(math.sqrt(16))      # 4.0\nprint(math.pow(2, 3))     # 8.0\nprint(math.pi)            # 3.14159...\n\n# random module\nimport random\nprint(random.randint(1, 10))  # Random int between 1-10\nprint(random.choice(['a', 'b', 'c']))  # Random choice\n\n# datetime module\nfrom datetime import datetime, timedelta\nnow = datetime.now()\nprint(now)\ntomorrow = now + timedelta(days=1)\nprint(tomorrow)\n\n# os module\nimport os\nprint(os.getcwd())  # Current working directory\nprint(os.listdir('.'))  # List files in current directory",
                        explanation: "Python's standard library provides many useful modules. Learn the most common ones for your needs.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Python has a rich standard library",
                    "math, os, sys, datetime, random are commonly used",
                    "Import only what you need",
                    "Explore standard library documentation"
                ],
                moduleId: "module7"
            )
        ]
        
        return CourseModule(
            id: "module7",
            title: "Modules and Standard Library",
            description: "Use import and from keywords. Introduction to key standard library modules (math, os, sys, etc.)",
            icon: "7.circle.fill",
            lessons: lessons
        )
    }
    
    // MARK: - Module 8: Advanced Topics
    private func createModule8() -> CourseModule {
        let lessons = [
            Lesson(
                id: "m8-l1",
                title: "List Comprehensions",
                content: """
                List comprehensions provide a concise way to create lists.
                
                **Basic Syntax:**
                ```python
                [expression for item in iterable]
                [expression for item in iterable if condition]
                ```
                
                **Benefits:**
                - More concise than loops
                - Often faster than loops
                - More Pythonic (idiomatic Python)
                
                **Equivalent Loop:**
                ```python
                # List comprehension
                squares = [x**2 for x in range(10)]
                
                # Equivalent loop
                squares = []
                for x in range(10):
                    squares.append(x**2)
                ```
                
                **Nested Comprehensions:**
                You can nest comprehensions for more complex operations.
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m8-ex1",
                        code: "# Basic list comprehension\nsquares = [x**2 for x in range(10)]\nprint(squares)  # [0, 1, 4, 9, 16, 25, 36, 49, 64, 81]\n\n# With condition\nevens = [x for x in range(20) if x % 2 == 0]\nprint(evens)  # [0, 2, 4, 6, 8, 10, 12, 14, 16, 18]\n\n# Transforming elements\nwords = [\"hello\", \"world\", \"python\"]\nlengths = [len(word) for word in words]\nprint(lengths)  # [5, 5, 6]\n\n# Nested comprehension\nmatrix = [[i*j for j in range(3)] for i in range(3)]\nprint(matrix)  # [[0, 0, 0], [0, 1, 2], [0, 2, 4]]",
                        explanation: "List comprehensions are concise and Pythonic. Use them for simple transformations and filtering.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "List comprehensions create lists concisely",
                    "Syntax: [expression for item in iterable]",
                    "Add conditions with: [expression for item in iterable if condition]",
                    "More Pythonic than equivalent loops"
                ],
                moduleId: "module8"
            ),
            Lesson(
                id: "m8-l2",
                title: "Dictionary Comprehensions",
                content: """
                Dictionary comprehensions create dictionaries in a concise way.
                
                **Basic Syntax:**
                ```python
                {key: value for item in iterable}
                {key: value for item in iterable if condition}
                ```
                
                **Common Use Cases:**
                - Transform existing dictionaries
                - Create dictionaries from lists
                - Filter dictionary items
                
                **Example:**
                ```python
                # Dictionary comprehension
                squares_dict = {x: x**2 for x in range(5)}
                # {0: 0, 1: 1, 2: 4, 3: 9, 4: 16}
                ```
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m8-ex2",
                        code: "# Basic dictionary comprehension\nsquares = {x: x**2 for x in range(5)}\nprint(squares)  # {0: 0, 1: 1, 2: 4, 3: 9, 4: 16}\n\n# From two lists\nkeys = ['a', 'b', 'c']\nvalues = [1, 2, 3]\ndict_from_lists = {k: v for k, v in zip(keys, values)}\nprint(dict_from_lists)  # {'a': 1, 'b': 2, 'c': 3}\n\n# With condition\nnumbers = [1, 2, 3, 4, 5, 6]\neven_squares = {x: x**2 for x in numbers if x % 2 == 0}\nprint(even_squares)  # {2: 4, 4: 16, 6: 36}\n\n# Transforming existing dictionary\noriginal = {'a': 1, 'b': 2, 'c': 3}\ndoubled = {k: v*2 for k, v in original.items()}\nprint(doubled)  # {'a': 2, 'b': 4, 'c': 6}",
                        explanation: "Dictionary comprehensions create dictionaries efficiently. Use them for transformations and filtering.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Dictionary comprehensions create dicts concisely",
                    "Syntax: {key: value for item in iterable}",
                    "Use zip() to combine two lists into a dictionary",
                    "Add conditions to filter items"
                ],
                moduleId: "module8"
            ),
            Lesson(
                id: "m8-l3",
                title: "Generators",
                content: """
                Generators are functions that return an iterator. They generate values on-the-fly, saving memory.
                
                **Generator Functions:**
                - Use `yield` instead of `return`
                - Can yield multiple times
                - State is preserved between calls
                
                **Generator Expressions:**
                - Similar to list comprehensions but with parentheses
                - `(expression for item in iterable)`
                
                **Benefits:**
                - Memory efficient (lazy evaluation)
                - Can represent infinite sequences
                - Only compute values when needed
                
                **When to Use:**
                - Large datasets
                - Infinite sequences
                - Memory-constrained environments
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m8-ex3",
                        code: "# Generator function\ndef countdown(n):\n    while n > 0:\n        yield n\n        n -= 1\n\nfor num in countdown(5):\n    print(num)  # 5, 4, 3, 2, 1\n\n# Generator expression\nsquares_gen = (x**2 for x in range(10))\nprint(list(squares_gen))  # [0, 1, 4, 9, 16, 25, 36, 49, 64, 81]\n\n# Memory efficient\n# List (stores all values)\nsquares_list = [x**2 for x in range(1000000)]  # Uses memory\n\n# Generator (generates on demand)\nsquares_gen = (x**2 for x in range(1000000))  # Memory efficient",
                        explanation: "Generators are memory-efficient. Use yield in functions or generator expressions for lazy evaluation.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Generators use yield instead of return",
                    "Generator expressions: (expression for item in iterable)",
                    "Memory efficient - generate values on demand",
                    "Use for large datasets or infinite sequences"
                ],
                moduleId: "module8"
            ),
            Lesson(
                id: "m8-l4",
                title: "Decorators",
                content: """
                Decorators are functions that modify other functions. They're a powerful feature for extending functionality.
                
                **Basic Concept:**
                - Decorator takes a function as argument
                - Returns a modified/enhanced function
                - Uses `@decorator_name` syntax
                
                **Common Uses:**
                - Timing function execution
                - Caching results
                - Logging
                - Access control
                - Function registration
                
                **How It Works:**
                ```python
                @decorator
                def my_function():
                    pass
                
                # Equivalent to:
                my_function = decorator(my_function)
                ```
                """,
                sections: [],
                codeExamples: [
                    CodeExample(
                        id: "m8-ex4",
                        code: "# Simple decorator\ndef my_decorator(func):\n    def wrapper():\n        print(\"Before function call\")\n        func()\n        print(\"After function call\")\n    return wrapper\n\n@my_decorator\ndef say_hello():\n    print(\"Hello!\")\n\nsay_hello()\n# Output:\n# Before function call\n# Hello!\n# After function call\n\n# Decorator with arguments\ndef timer(func):\n    import time\n    def wrapper(*args, **kwargs):\n        start = time.time()\n        result = func(*args, **kwargs)\n        end = time.time()\n        print(f\"{func.__name__} took {end-start:.4f} seconds\")\n        return result\n    return wrapper\n\n@timer\ndef slow_function():\n    time.sleep(1)\n    return \"Done\"\n\nslow_function()",
                        explanation: "Decorators modify functions. Use @ syntax for clean application. They're powerful for cross-cutting concerns.",
                        title: nil,
                        output: nil
                    )
                ],
                keyTakeaways: [
                    "Decorators modify or enhance functions",
                    "Use @decorator_name syntax",
                    "Decorators are functions that take functions as arguments",
                    "Common uses: timing, caching, logging"
                ],
                moduleId: "module8"
            )
        ]
        
        return CourseModule(
            id: "module8",
            title: "Advanced Topics",
            description: "Advanced techniques and Pythonic syntax: Comprehensions (lists, dictionaries), Generators, and Decorators for concise code",
            icon: "8.circle.fill",
            lessons: lessons
        )
    }
    
    // MARK: - Exercises
    private func createAllExercises() -> [Exercise] {
        var allExercises: [Exercise] = []
        
        // Module 1 Exercises
        allExercises.append(contentsOf: [
            Exercise(
                id: "m1-quiz-1",
                type: .quiz,
                title: "Python Fundamentals Quiz",
                moduleId: "module1",
                lessonId: nil,
                quizQuestions: QuizQuestionsGenerator.generateModule1Questions()
            ),
            Exercise(
                id: "m1-comp-1",
                type: .codeCompletion,
                title: "Code Completion Exercises",
                moduleId: "module1",
                lessonId: nil,
                codeCompletionExercises: CodeCompletionGenerator.generateModule1Exercises()
            )
        ])
        
        // Module 2 Exercises
        allExercises.append(contentsOf: [
            Exercise(
                id: "m2-quiz-1",
                type: .quiz,
                title: "Data Structures Quiz",
                moduleId: "module2",
                lessonId: nil,
                quizQuestions: QuizQuestionsGenerator.generateModule2Questions()
            ),
            Exercise(
                id: "m2-comp-1",
                type: .codeCompletion,
                title: "Code Completion Exercises",
                moduleId: "module2",
                lessonId: nil,
                codeCompletionExercises: CodeCompletionGenerator.generateModule2Exercises()
            ),
            Exercise(
                id: "m2-challenge-1",
                type: .codingChallenge,
                title: "Find Maximum in List",
                moduleId: "module2",
                lessonId: "m2-l1",
                challengeDescription: "Write a function that finds the maximum value in a list of numbers. Return the maximum value.",
                testCases: [
                    TestCase(id: "t1", input: "[1, 5, 3, 9, 2]", expectedOutput: "9", description: "Basic test"),
                    TestCase(id: "t2", input: "[-10, -5, -20]", expectedOutput: "-5", description: "Negative numbers"),
                    TestCase(id: "t3", input: "[42]", expectedOutput: "42", description: "Single element")
                ],
                starterCode: "def find_max(numbers):\n    # Your code here\n    pass"
            )
        ])
        
        // Module 3 Exercises
        allExercises.append(contentsOf: [
            Exercise(
                id: "m3-quiz-1",
                type: .quiz,
                title: "Control Flow Quiz",
                moduleId: "module3",
                lessonId: nil,
                quizQuestions: QuizQuestionsGenerator.generateModule3Questions()
            ),
            Exercise(
                id: "m3-comp-1",
                type: .codeCompletion,
                title: "Code Completion Exercises",
                moduleId: "module3",
                lessonId: nil,
                codeCompletionExercises: CodeCompletionGenerator.generateModule3Exercises()
            ),
            Exercise(
                id: "m3-challenge-1",
                type: .codingChallenge,
                title: "Sum Even Numbers",
                moduleId: "module3",
                lessonId: "m3-l2",
                challengeDescription: "Write a function that sums all even numbers from 1 to n (inclusive).",
                testCases: [
                    TestCase(id: "t1", input: "10", expectedOutput: "30", description: "Sum evens 1-10"),
                    TestCase(id: "t2", input: "5", expectedOutput: "6", description: "Sum evens 1-5"),
                    TestCase(id: "t3", input: "1", expectedOutput: "0", description: "No evens")
                ],
                starterCode: "def sum_evens(n):\n    # Your code here\n    pass"
            )
        ])
        
        // Module 4 Exercises
        allExercises.append(contentsOf: [
            Exercise(
                id: "m4-quiz-1",
                type: .quiz,
                title: "Functions Quiz",
                moduleId: "module4",
                lessonId: nil,
                quizQuestions: QuizQuestionsGenerator.generateModule4Questions()
            ),
            Exercise(
                id: "m4-comp-1",
                type: .codeCompletion,
                title: "Code Completion Exercises",
                moduleId: "module4",
                lessonId: nil,
                codeCompletionExercises: CodeCompletionGenerator.generateModule4Exercises()
            ),
            Exercise(
                id: "m4-challenge-1",
                type: .codingChallenge,
                title: "Calculate Factorial",
                moduleId: "module4",
                lessonId: "m4-l1",
                challengeDescription: "Write a function that calculates the factorial of a number. Factorial of n is n * (n-1) * ... * 1.",
                testCases: [
                    TestCase(id: "t1", input: "5", expectedOutput: "120", description: "5! = 120"),
                    TestCase(id: "t2", input: "0", expectedOutput: "1", description: "0! = 1"),
                    TestCase(id: "t3", input: "3", expectedOutput: "6", description: "3! = 6")
                ],
                starterCode: "def factorial(n):\n    # Your code here\n    pass"
            )
        ])
        
        // Module 5 Exercises
        allExercises.append(contentsOf: [
            Exercise(
                id: "m5-quiz-1",
                type: .quiz,
                title: "Object-Oriented Programming Quiz",
                moduleId: "module5",
                lessonId: nil,
                quizQuestions: QuizQuestionsGenerator.generateModule5Questions()
            ),
            Exercise(
                id: "m5-comp-1",
                type: .codeCompletion,
                title: "Code Completion Exercises",
                moduleId: "module5",
                lessonId: nil,
                codeCompletionExercises: CodeCompletionGenerator.generateModule5Exercises()
            )
        ])
        
        // Module 6 Exercises
        allExercises.append(contentsOf: [
            Exercise(
                id: "m6-quiz-1",
                type: .quiz,
                title: "Error Handling & Files Quiz",
                moduleId: "module6",
                lessonId: nil,
                quizQuestions: QuizQuestionsGenerator.generateModule6Questions()
            ),
            Exercise(
                id: "m6-comp-1",
                type: .codeCompletion,
                title: "Code Completion Exercises",
                moduleId: "module6",
                lessonId: nil,
                codeCompletionExercises: CodeCompletionGenerator.generateModule6Exercises()
            )
        ])
        
        // Module 7 Exercises
        allExercises.append(contentsOf: [
            Exercise(
                id: "m7-quiz-1",
                type: .quiz,
                title: "Modules & Standard Library Quiz",
                moduleId: "module7",
                lessonId: nil,
                quizQuestions: QuizQuestionsGenerator.generateModule7Questions()
            ),
            Exercise(
                id: "m7-comp-1",
                type: .codeCompletion,
                title: "Code Completion Exercises",
                moduleId: "module7",
                lessonId: nil,
                codeCompletionExercises: CodeCompletionGenerator.generateModule7Exercises()
            )
        ])
        
        // Module 8 Exercises
        allExercises.append(contentsOf: [
            Exercise(
                id: "m8-quiz-1",
                type: .quiz,
                title: "Advanced Topics Quiz",
                moduleId: "module8",
                lessonId: nil,
                quizQuestions: QuizQuestionsGenerator.generateModule8Questions()
            ),
            Exercise(
                id: "m8-comp-1",
                type: .codeCompletion,
                title: "Code Completion Exercises",
                moduleId: "module8",
                lessonId: nil,
                codeCompletionExercises: CodeCompletionGenerator.generateModule8Exercises()
            )
        ])
        
        return allExercises
    }
    
    func getExercises(forModule moduleId: String) -> [Exercise] {
        return exercises.filter { $0.moduleId == moduleId }
    }
    
    func getExercises(forLesson lessonId: String) -> [Exercise] {
        return exercises.filter { $0.lessonId == lessonId }
    }
    
    func getCodingChallenges(forModule moduleId: String) -> [Exercise] {
        return exercises.filter { $0.moduleId == moduleId && $0.type == .codingChallenge }
    }
    
    func getQuizzes(forModule moduleId: String? = nil) -> [Exercise] {
        var quizzes = exercises.filter { $0.type == .quiz }
        if let moduleId = moduleId {
            quizzes = quizzes.filter { $0.moduleId == moduleId }
        }
        return quizzes
    }
    
    func getCodeCompletions(forModule moduleId: String? = nil) -> [Exercise] {
        var completions = exercises.filter { $0.type == .codeCompletion }
        if let moduleId = moduleId {
            completions = completions.filter { $0.moduleId == moduleId }
        }
        return completions
    }
}
