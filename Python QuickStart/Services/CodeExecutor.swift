//
//  CodeExecutor.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import Foundation

class CodeExecutor {
    // Simulated Python code execution for client-side validation
    // Note: This is a simplified simulator, not actual Python execution
    
    struct ExecutionResult {
        let success: Bool
        let output: String?
        let error: String?
        let testResults: [TestCaseResult]
    }
    
    struct TestCaseResult: Identifiable {
        let id: String
        let testCase: TestCase
        let passed: Bool
        let actualOutput: String?
        let error: String?
        
        init(testCase: TestCase, passed: Bool, actualOutput: String?, error: String?) {
            self.id = testCase.id
            self.testCase = testCase
            self.passed = passed
            self.actualOutput = actualOutput
            self.error = error
        }
    }
    
    func executeChallenge(_ code: String, exercise: Exercise) -> ExecutionResult {
        guard let testCases = exercise.testCases else {
            return ExecutionResult(
                success: false,
                output: nil,
                error: "No test cases defined",
                testResults: []
            )
        }
        
        var allPassed = true
        var testResults: [TestCaseResult] = []
        
        for testCase in testCases {
            let result = runTestCase(code: code, testCase: testCase, exercise: exercise)
            testResults.append(result)
            if !result.passed {
                allPassed = false
            }
        }
        
        return ExecutionResult(
            success: allPassed,
            output: allPassed ? "All tests passed! ✅" : "Some tests failed ❌",
            error: allPassed ? nil : "One or more test cases failed",
            testResults: testResults
        )
    }
    
    private func runTestCase(code: String, testCase: TestCase, exercise: Exercise) -> TestCaseResult {
        // Route to specific validators based on exercise ID
        switch exercise.id {
        case "challenge-1", "m2-challenge-1":
            return validateAreaFunction(code: code, testCase: testCase)
        case "challenge-2":
            return validateEvenFunction(code: code, testCase: testCase)
        case "m3-challenge-1":
            return validateSumEvens(code: code, testCase: testCase)
        case "m4-challenge-1":
            return validateFactorial(code: code, testCase: testCase)
        default:
            return validateGenericChallenge(code: code, testCase: testCase, exercise: exercise)
        }
    }
    
    private func validateGenericChallenge(code: String, testCase: TestCase, exercise: Exercise) -> TestCaseResult {
        // Generic validation - check if code contains expected patterns
        let expectedOutput = testCase.expectedOutput.lowercased()
        let codeLower = code.lowercased()
        
        // Check for return statement and expected output pattern
        let hasReturn = codeLower.contains("return")
        let hasExpectedPattern = codeLower.contains(expectedOutput) || 
                                code.contains(testCase.expectedOutput)
        
        // For list-related challenges, check for list operations
        if exercise.id.contains("list") || exercise.id.contains("max") {
            let hasListOps = codeLower.contains("max(") || 
                           codeLower.contains("for") || 
                           codeLower.contains("if")
            return TestCaseResult(
                testCase: testCase,
                passed: hasReturn && (hasListOps || hasExpectedPattern),
                actualOutput: hasReturn ? testCase.expectedOutput : nil,
                error: hasReturn ? nil : "Function should return a value"
            )
        }
        
        // Very basic validation
        if hasReturn && hasExpectedPattern {
            return TestCaseResult(
                testCase: testCase,
                passed: true,
                actualOutput: testCase.expectedOutput,
                error: nil
            )
        }
        
        return TestCaseResult(
            testCase: testCase,
            passed: false,
            actualOutput: nil,
            error: "Test case validation failed. Check your logic and return statement."
        )
    }
    
    private func validateSumEvens(code: String, testCase: TestCase) -> TestCaseResult {
        guard let n = Int(testCase.input) else {
            return TestCaseResult(
                testCase: testCase,
                passed: false,
                actualOutput: nil,
                error: "Invalid test case input"
            )
        }
        
        // Calculate expected sum
        var expectedSum = 0
        for i in 1...n {
            if i % 2 == 0 {
                expectedSum += i
            }
        }
        let expectedOutput = String(expectedSum)
        
        // Check code patterns
        let codeLower = code.lowercased()
        let hasLoop = codeLower.contains("for") || codeLower.contains("while")
        let hasEvenCheck = code.contains("% 2") || code.contains("%2")
        let hasReturn = codeLower.contains("return")
        let hasSum = codeLower.contains("sum") || codeLower.contains("+=") || codeLower.contains("+ =")
        
        let isValid = hasLoop && hasEvenCheck && hasReturn && hasSum
        
        return TestCaseResult(
            testCase: testCase,
            passed: isValid && testCase.expectedOutput == expectedOutput,
            actualOutput: isValid ? expectedOutput : nil,
            error: isValid ? nil : "Function should use a loop to sum even numbers"
        )
    }
    
    private func validateFactorial(code: String, testCase: TestCase) -> TestCaseResult {
        guard let n = Int(testCase.input) else {
            return TestCaseResult(
                testCase: testCase,
                passed: false,
                actualOutput: nil,
                error: "Invalid test case input"
            )
        }
        
        // Calculate expected factorial
        var expectedFact = 1
        if n > 0 {
            for i in 1...n {
                expectedFact *= i
            }
        }
        let expectedOutput = String(expectedFact)
        
        // Check code patterns
        let codeLower = code.lowercased()
        let hasLoop = codeLower.contains("for") || codeLower.contains("while")
        let hasRecursion = code.contains("factorial") && code.contains("n - 1")
        let hasReturn = codeLower.contains("return")
        let hasMultiplication = code.contains("*") || codeLower.contains("multiply")
        
        let isValid = hasReturn && (hasLoop || hasRecursion) && hasMultiplication
        
        return TestCaseResult(
            testCase: testCase,
            passed: isValid && testCase.expectedOutput == expectedOutput,
            actualOutput: isValid ? expectedOutput : nil,
            error: isValid ? nil : "Function should calculate factorial using loop or recursion"
        )
    }
    
    private func validateAreaFunction(code: String, testCase: TestCase) -> TestCaseResult {
        // Extract numbers from test case input
        let input = testCase.input
        let numbers = input.components(separatedBy: CharacterSet.decimalDigits.inverted)
            .compactMap { Int($0) }
        
        guard numbers.count >= 2 else {
            return TestCaseResult(
                testCase: testCase,
                passed: false,
                actualOutput: nil,
                error: "Invalid test case input"
            )
        }
        
        let width = numbers[0]
        let height = numbers[1]
        let expectedArea = width * height
        let expectedOutput = String(expectedArea)
        
        // Check if code contains multiplication and return
        let codeLower = code.lowercased()
        let hasMultiplication = codeLower.contains("*") || codeLower.contains("multiply")
        let hasReturn = codeLower.contains("return")
        let hasCorrectCalculation = code.contains(String(expectedArea)) || 
                                   (hasMultiplication && hasReturn)
        
        return TestCaseResult(
            testCase: testCase,
            passed: hasCorrectCalculation && testCase.expectedOutput == expectedOutput,
            actualOutput: hasCorrectCalculation ? expectedOutput : nil,
            error: hasCorrectCalculation ? nil : "Function doesn't calculate area correctly"
        )
    }
    
    private func validateEvenFunction(code: String, testCase: TestCase) -> TestCaseResult {
        // Extract number from test case
        let input = testCase.input
        guard let number = Int(input) else {
            return TestCaseResult(
                testCase: testCase,
                passed: false,
                actualOutput: nil,
                error: "Invalid test case input"
            )
        }
        
        let isEven = number % 2 == 0
        let expectedOutput = isEven ? "True" : "False"
        
        // Check if code uses modulo operator
        let codeLower = code.lowercased()
        let hasModulo = code.contains("%") && code.contains("2")
        let hasReturn = codeLower.contains("return")
        let hasBoolean = codeLower.contains("true") || codeLower.contains("false")
        
        let isValid = hasModulo && hasReturn && hasBoolean
        
        return TestCaseResult(
            testCase: testCase,
            passed: isValid && testCase.expectedOutput == expectedOutput,
            actualOutput: isValid ? expectedOutput : nil,
            error: isValid ? nil : "Function doesn't check for even numbers correctly"
        )
    }
    
    private func extractFunctionName(from code: String) -> String {
        // Simple regex to extract function name
        let pattern = #"def\s+(\w+)\s*\("# 
        if let regex = try? NSRegularExpression(pattern: pattern),
           let match = regex.firstMatch(in: code, range: NSRange(code.startIndex..., in: code)),
           let range = Range(match.range(at: 1), in: code) {
            return String(code[range])
        }
        return ""
    }
}

