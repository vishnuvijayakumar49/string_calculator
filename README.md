String Calculator
A simple string-based calculator with a single method:

int add(string numbers)

Features
Returns the sum of comma or newline-separated numbers.
Supports custom delimiters (e.g., //;\n1;2 → 3).
Returns 0 for empty input.
Throws an exception for negative numbers, listing all negatives in the message.
Examples
"" → 0  
"1" → 1  
"1,5" → 6  
"1\n2,3" → 6  
"//;\n1;2" → 3  