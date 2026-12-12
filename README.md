# Student Grade Calculator

## CPAN-133 — Operating Systems

**Team Alpha**

### Project Description

The Student Grade Calculator is an interactive, menu-driven Bash application designed to calculate and display students' academic results. It accepts subject names and marks, validates user input, calculates totals, averages, percentages and GPA, and determines individual and overall pass/fail status.

## Team Members and Contributions

| Member             | Responsibility                                                                       |
| ------------------ | ------------------------------------------------------------------------------------ |
| Aditya (Team Lead) | Letter grade conversion, GPA calculation and application integration                 |
| Taranbir Sekhon    | Subject and marks input, input validation, total, average and percentage calculation |
| Warren             | Pass/fail determination and final grade summary                                      |

## Features

1. Enter subjects and marks with input validation.
2. Calculate total marks, average and percentage.
3. Convert numerical marks into letter grades.
4. Calculate GPA using a 4.0 grading scale.
5. Determine individual and overall pass/fail status.
6. Display a complete grade summary.
7. Configure the passing mark using a command-line argument.

## Requirements

- Bash shell
- UNIX/Linux or Git Bash on Windows
- awk utility

## How to Run

From the repository root, execute:

bash student-grade-calculator/student_grade_calculator.sh

The default passing mark is 50.

To use a custom passing mark, execute:

bash student-grade-calculator/student_grade_calculator.sh 60

## Grading Scale

| Marks  | Letter Grade | GPA Points |
| ------ | ------------ | ---------- |
| 80–100 | A            | 4.0        |
| 70–79  | B            | 3.0        |
| 60–69  | C            | 2.0        |
| 50–59  | D            | 1.0        |
| 0–49   | F            | 0.0        |

This grading scale was selected for the project. All subjects have equal weight. The configurable passing mark does not change the letter grade scale.

## Project Files

| File                        | Purpose                       |
| --------------------------- | ----------------------------- |
| student_grade_calculator.sh | Main interactive menu         |
| input_marks.sh              | Input and validation          |
| calculate_totals.sh         | Total, average and percentage |
| letter_grade.sh             | Letter grade conversion       |
| calculate_gpa.sh            | Grade points and GPA          |
| pass_fail.sh                | Pass/fail determination       |
| grade_summary.sh            | Final academic summary        |

## Shell Scripting Concepts Used

- Variables and arrays
- Conditional statements
- For and while loops
- Case statements
- Functions
- Command-line arguments
- Arithmetic expansion
- Command substitution
- Input validation
- Formatted output

## Sample Test Results

| Subject | Marks | Grade | GPA Points | Status |
| ------- | ----: | ----- | ---------: | ------ |
| Math    |    90 | A     |        4.0 | PASS   |
| English |    80 | A     |        4.0 | PASS   |
| Science |    40 | F     |        0.0 | FAIL   |

- Total: 210/300
- Average: 70.00
- Percentage: 70.00%
- Overall GPA: 2.67
- Passed subjects: 2
- Failed subjects: 1
- Overall result: FAIL

## Testing

The application was tested with valid marks, invalid marks, empty inputs, grading boundaries, all-pass results, mixed pass/fail results and custom passing marks. The observed results matched the expected calculations.
