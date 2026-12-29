# WEEK 4 — DAY 06
# Joining and Converting Text in Excel

**Duration:** 2 Hours  
**Software:** Microsoft Excel 2021  
**Topic:** CONCAT, TEXTJOIN, TEXT, VALUE and EXACT

---

## 1. Introduction

In business environments, data is not always stored in a format that is immediately useful.

For example:

- Customer first and last names may be stored in separate columns.
- Imported financial values may be stored as text.
- Currency symbols and commas may be mixed with numerical values.
- Dates and percentages may require specific display formats.
- Customer IDs may need exact validation.

Excel provides text functions that help us combine, format, convert and compare data.

These functions are particularly useful in business reporting, data cleaning, financial analysis and preparing datasets for further analysis.

---

# 2. CONCAT Function

## Definition

CONCAT combines text from multiple cells or text strings into a single text string.

**Syntax:**

`=CONCAT(text1,[text2],...)`

### Why does it exist?

Business information is frequently distributed across multiple columns.

For example, a customer database might store:

| First Name | Last Name |
|---|---|
| Rahul | Kumar |
| Priya | Sharma |
| Amit | Verma |

Instead of manually typing complete names, CONCAT combines the columns automatically.

### How does it work?

Suppose:

- A2 = Rahul
- B2 = Kumar

**Example 1: Combine without a space**

`=CONCAT(A2,B2)`

Result: `RahulKumar`

**Example 2: Combine with a space**

`=CONCAT(A2," ",B2)`

Result: `Rahul Kumar`

**Example 3: Add descriptive text**

`=CONCAT("Customer: ",A2," ",B2)`

Result: `Customer: Rahul Kumar`

**Example 4: Combine name and branch**

If C2 contains Dhanbad:

`=CONCAT(A2," ",B2," - ",C2)`

Result: `Rahul Kumar - Dhanbad`

### Business applications

- Creating complete customer names.
- Generating customer labels.
- Preparing invoice descriptions.
- Creating readable transaction references.
- Combining product codes and categories.

### Important points

1. CONCAT does not automatically insert spaces.
2. Separators must be supplied manually.
3. CONCAT returns text.
4. It does not modify the original cells.

---

# 3. TEXTJOIN Function

## Definition

TEXTJOIN combines multiple text values using a specified delimiter and optionally ignores empty cells.

**Syntax:**

`=TEXTJOIN(delimiter,ignore_empty,text1,[text2],...)`

### Why does it exist?

CONCAT requires you to insert separators manually between values.

TEXTJOIN solves this problem by allowing you to specify one delimiter that Excel automatically inserts between the supplied values.

### Understanding the arguments

**1. delimiter**

Specifies what should appear between the values.

Examples:

- `" "` — space
- `"-"` — hyphen
- `", "` — comma followed by space
- `" | "` — vertical separator

**2. ignore_empty**

Controls whether empty cells should be ignored.

- TRUE: Ignore empty cells.
- FALSE: Preserve empty positions between values.

**3. text1, text2, etc.**

The cells or text strings that need to be combined.

### Practical example

Suppose:

| First Name | Middle Name | Last Name |
|---|---|---|
| Rahul | Kumar | Sharma |
| Priya | | Singh |
| Amit | Raj | Verma |

Formula:

`=TEXTJOIN(" ",TRUE,A2:C2)`

Results:

- Rahul Kumar Sharma
- Priya Singh
- Amit Raj Verma

Notice that the empty middle name does not create an unwanted extra separator.

### Different delimiter examples

**Space-separated:**

`=TEXTJOIN(" ",TRUE,A2:C2)`

**Hyphen-separated:**

`=TEXTJOIN("-",TRUE,A2:C2)`

**Comma-separated:**

`=TEXTJOIN(", ",TRUE,A2:C2)`

**Vertical separator:**

`=TEXTJOIN(" | ",TRUE,A2:C2)`

### CONCAT vs TEXTJOIN

| Feature | CONCAT | TEXTJOIN |
|---|---|---|
| Combines text | Yes | Yes |
| Automatic delimiter | No | Yes |
| Ignores empty cells | No dedicated argument | Yes |
| Suitable for lists | Yes | Particularly useful |
| Returns text | Yes | Yes |

### Important limitation

TEXTJOIN with `ignore_empty=TRUE` ignores genuinely empty cells, but a cell containing a space character is not necessarily considered empty.

For dirty imported data, clean the cells before joining them.

---

# 4. TEXT Function

## Definition

TEXT converts a numerical value or date into text using a specified number format.

**Syntax:**

`=TEXT(value,format_text)`

### Why does it exist?

Excel stores numbers and dates as numerical values.

However, business reports often require readable formats.

For example:

- 1250000 should appear as ₹12,50,000.
- 0.185 should appear as 18.50%.
- A date should appear as 24-Dec-2026.

TEXT helps control how these values appear when included in a text-based report.

## 4.1 Number formatting

Suppose A2 contains 45000.

**Without separators:**

`=TEXT(A2,"0")`

Result: `45000`

**With thousand separators:**

`=TEXT(A2,"#,##0")`

Result: `45,000`

**Indian number grouping:**

`=TEXT(A2,"##,##,##0")`

For 1250000:

Result: `12,50,000`

## 4.2 Currency formatting

**Without decimal places:**

`=TEXT(A2,"₹#,##0")`

Result: `₹45,000`

**With two decimal places:**

`=TEXT(A2,"₹#,##0.00")`

Result: `₹45,000.00`

## 4.3 Percentage formatting

Excel stores percentages as decimal values.

For example:

- 18.5% is stored as 0.185.
- 7.5% is stored as 0.075.

**Two decimal places:**

`=TEXT(A4,"0.00%")`

If A4 = 0.185, result = `18.50%`.

**One decimal place:**

`=TEXT(A5,"0.0%")`

If A5 = 0.075, result = `7.5%`.

Remember: the percentage format multiplies the underlying decimal by 100 for display.

## 4.4 Date formatting

Suppose A6 contains a valid Excel date representing 24 December 2026.

| Format code | Result |
|---|---|
| `"dd-mm-yyyy"` | 24-12-2026 |
| `"dd-mmm-yyyy"` | 24-Dec-2026 |
| `"mmmm"` | December |
| `"mmm-yy"` | Dec-26 |
| `"dddd"` | Thursday |
| `"dd/mm/yy"` | 24/12/26 |

**Example:**

`=TEXT(A6,"dd-mmm-yyyy")`

Result: `24-Dec-2026`

## 4.5 Combining TEXT with CONCAT

Suppose:

- A2 = Rahul
- B2 = 45000

Formula:

`=CONCAT(A2," generated revenue of ",TEXT(B2,"₹#,##0"),".")`

Result:

`Rahul generated revenue of ₹45,000.`

### Business applications

- Sales performance reports.
- Invoice descriptions.
- Dashboard statements.
- Financial summaries.
- Monthly reporting.
- Customer communication.

### Important limitation

TEXT returns text, not a numerical value.

For example:

`=TEXT(A2,"₹#,##0")`

The output looks like currency, but it is text.

Do not use formatted text as a replacement for the original numerical value in financial calculations.

Keep the original number in a separate cell.

---

# 5. VALUE Function

## Definition

VALUE converts text that represents a number into an actual numerical value.

**Syntax:**

`=VALUE(text)`

### Why does it exist?

Data imported from external systems, websites or CSV files may contain numbers stored as text.

Excel may not treat those values as proper numbers.

For example, a cell may contain `"45000"` as text instead of numeric 45000.

VALUE converts suitable numeric text into a number.

### Practical examples

| Imported value | Formula | Result |
|---|---|---|
| `"45000"` | `=VALUE(A2)` | 45000 |
| `"1250.50"` | `=VALUE(A3)` | 1250.50 |
| `"18%"` | `=VALUE(A4)` | 18% |

### Converting currency-formatted text

Suppose A25 contains:

`₹45000`

Formula:

`=VALUE(SUBSTITUTE(A25,"₹",""))`

How it works:

1. SUBSTITUTE removes the rupee symbol.
2. The remaining text becomes `"45000"`.
3. VALUE converts it into numeric 45000.

### Removing commas and currency symbols

Suppose A26 contains:

`₹1,25,000`

Formula:

`=VALUE(SUBSTITUTE(SUBSTITUTE(A26,",",""),"₹",""))`

Step-by-step:

1. The inner SUBSTITUTE removes commas.
2. The outer SUBSTITUTE removes the rupee symbol.
3. VALUE converts the remaining numeric text.

Result: 125000

### A more defensive formula

If imported data may contain leading or trailing spaces:

`=VALUE(TRIM(SUBSTITUTE(SUBSTITUTE(A26,",",""),"₹","")))`

TRIM removes unnecessary standard spaces before conversion.

### Business applications

- Converting imported sales figures.
- Preparing financial datasets.
- Cleaning CSV files.
- Converting numerical text before aggregation.
- Preparing data for SUM, AVERAGE and other calculations.

### Important distinction

VALUE cannot convert every type of text.

For example:

- `"45000"` can be converted.
- `"₹45000"` generally needs cleaning first.
- `"N/A"` cannot be converted into a number using VALUE.

---

# 6. EXACT Function

## Definition

EXACT compares two text strings and returns TRUE if they are identical, including their letter cases and spaces.

**Syntax:**

`=EXACT(text1,text2)`

### Why does it exist?

Excel's ordinary text comparison is generally case-insensitive.

However, business datasets sometimes require precise comparisons.

For example:

- Validating customer IDs.
- Checking product codes.
- Comparing transaction references.
- Detecting differences in imported text.
- Checking whether two strings are exactly identical.

### Practical examples

| Formula | Result | Explanation |
|---|---|---|
| `=EXACT("Rahul","Rahul")` | TRUE | Identical |
| `=EXACT("Rahul","rahul")` | FALSE | Different case |
| `=EXACT("Dhanbad","Dhanbad ")` | FALSE | Extra space |
| `=EXACT("Laptop","Computer")` | FALSE | Different text |
| `=EXACT("CUS001","CUS001")` | TRUE | Identical IDs |

### EXACT vs ordinary comparison

Suppose:

- A2 = Dhanbad
- B2 = DHANBAD

Ordinary comparison:

`=A2=B2`

Result: TRUE

EXACT comparison:

`=EXACT(A2,B2)`

Result: FALSE

### Business application

Imagine a company receives customer IDs from two different systems.

System A: `CUS001`

System B: `cus001`

If the business requires exact character matching, EXACT can identify the difference.

### Important points

1. EXACT is case-sensitive.
2. Spaces matter.
3. It returns TRUE or FALSE.
4. It compares text; it does not clean or correct text automatically.

---

# 7. Combining Functions in Business Reporting

The real value of these functions appears when they are combined.

Consider a sales reporting dataset:

| Column | Information | Example |
|---|---|---|
| A | Salesperson | Rahul |
| B | Branch | Dhanbad |
| C | Revenue | 125000 |
| D | Target | 150000 |
| E | Achievement | 83.33% |
| F | Order ID | ORD20260045 |

## Example 1: Salesperson label

`=CONCAT("Salesperson: ",A2)`

Result:

Salesperson: Rahul

## Example 2: Branch label

`=CONCAT("Branch"," - ",B2)`

Result:

Branch - Dhanbad

## Example 3: Revenue statement

`=CONCAT(A2," generated revenue of ",TEXT(C2,"₹##,##,##0"))`

Result:

Rahul generated revenue of ₹1,25,000

## Example 4: Achievement statement

`=CONCAT("Target achievement: ",TEXT(E2,"0.00%"))`

Result:

Target achievement: 83.33%

## Example 5: Complete sales report

`=TEXTJOIN(" | ",TRUE,A2,B2,TEXT(C2,"₹##,##,##0"),TEXT(E2,"0.00%"))`

Result:

Rahul | Dhanbad | ₹1,25,000 | 83.33%

Notice that TEXTJOIN already returns the complete text string. Wrapping it inside CONCAT is unnecessary.

## Example 6: Convert imported financial data

If H2 contains text `"₹1,25,000"`:

`=VALUE(SUBSTITUTE(SUBSTITUTE(H2,",",""),"₹",""))`

Result: 125000 as a numerical value.

## Example 7: Validate an order ID

If F2 and G2 contain two order IDs:

`=EXACT(F2,G2)`

Returns TRUE if both IDs match exactly, otherwise FALSE.

---

# 8. Common Mistakes

| Mistake | Why it happens | Correct approach |
|---|---|---|
| CONCAT produces RahulKumar | No separator was supplied | Add `" "` |
| TEXTJOIN produces unexpected spacing | Source cells contain spaces | Clean source data |
| TEXT output cannot be summed properly | TEXT returns text | Retain original numeric values |
| VALUE returns #VALUE! | Currency symbols or other characters remain | Clean text before conversion |
| Percentage displays incorrectly | Wrong percentage format | Use `"0.00%"` or `"0.0%"` |
| EXACT returns FALSE unexpectedly | Case or spaces differ | Inspect and clean the source values |
| Unnecessary nested functions | Functions are combined without need | Use the simplest formula that solves the problem |

---

# 9. Formula Reference Sheet

| Function | Syntax | Main purpose |
|---|---|---|
| CONCAT | `=CONCAT(text1,text2,...)` | Combine text |
| TEXTJOIN | `=TEXTJOIN(delimiter,ignore_empty,text1,...)` | Join text with separators |
| TEXT | `=TEXT(value,format_text)` | Format a number/date as text |
| VALUE | `=VALUE(text)` | Convert numeric text into a number |
| EXACT | `=EXACT(text1,text2)` | Compare text precisely |

### Useful combinations

**Join first and last name:**

`=CONCAT(A2," ",B2)`

**Join a range while ignoring empty cells:**

`=TEXTJOIN(" ",TRUE,A2:C2)`

**Format a financial value:**

`=TEXT(A2,"₹#,##0.00")`

**Convert imported currency text:**

`=VALUE(SUBSTITUTE(SUBSTITUTE(A2,",",""),"₹",""))`

**Compare two text strings exactly:**

`=EXACT(A2,B2)`

**Generate a financial statement:**

`=CONCAT(A2," generated revenue of ",TEXT(B2,"₹#,##0"))`

---

# 10. Quick Revision

1. CONCAT joins text but does not automatically insert separators.
2. TEXTJOIN joins multiple values using a delimiter and can ignore empty cells.
3. TEXT converts numerical values and dates into formatted text.
4. VALUE converts suitable numeric text into actual numbers.
5. EXACT performs case-sensitive and space-sensitive text comparison.

**The bigger lesson:** These functions help transform raw business data into clean, consistent and readable information. This is particularly important when preparing data for analysis, reporting and decision-making.

---

**Week 4 — Day 06: Completed**

Next: **Week 4 — Day 07: Integrated Practical Assessment**

The assessment will combine conditional functions, SUMPRODUCT, text extraction, text cleaning, searching, replacing, joining and conversion functions.

**Assessment format:** 100 marks, entirely practical, no theory questions.