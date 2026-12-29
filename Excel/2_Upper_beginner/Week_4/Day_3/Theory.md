# Week 4 – Day 03: Text Extraction Functions in Excel

## 1. Introduction to Text Extraction

Text extraction means taking a specific portion of text from a larger text value.

In business datasets, information is frequently stored in structured text formats, such as:

- Customer IDs
- Product SKUs
- Order IDs
- Invoice numbers
- Employee codes
- Transaction references

For example:

`LAP-DELL-001`

This product SKU contains three pieces of information:

- `LAP` – Product category
- `DELL` – Brand
- `001` – Serial number

Instead of manually separating these values, Excel provides functions that can extract them automatically.

### Why is text extraction important?

Suppose an e-commerce company has 50,000 product records. Each SKU contains the category, brand, and serial number.

The company wants to analyse:

- Sales by product category.
- Sales by brand.
- Number of products registered.
- Duplicate or incorrectly formatted product codes.

Manually separating 50,000 records would be inefficient. Text extraction functions automate this process.

The four functions covered today are:

1. LEFT
2. RIGHT
3. MID
4. LEN

---

# 2. LEFT Function

## Definition

The LEFT function extracts a specified number of characters from the beginning (left side) of a text string.

### Syntax

`=LEFT(text,[num_chars])`

Arguments:

- `text`: The original text or cell reference.
- `num_chars`: Number of characters to extract.

The second argument is optional. If omitted, Excel returns the first character.

### Examples

Suppose A2 contains:

`LAP-DELL-001`

| Formula | Result |
|---|---|
| `=LEFT(A2,3)` | LAP |
| `=LEFT(A2,7)` | LAP-DELL |
| `=LEFT(A2,4)` | LAP- |
| `=LEFT(A2)` | L |

### Important behaviour

If you request more characters than the text contains, Excel returns all available characters.

For example:

`=LEFT("LG",5)`

Result: `LG`

### Business application

A product SKU may begin with a category code:

- LAP = Laptop
- MOB = Mobile
- KEY = Keyboard
- MON = Monitor
- TAB = Tablet

Formula:

`=LEFT(A2,3)`

This allows the company to create a separate category column for sales analysis.

---

# 3. RIGHT Function

## Definition

The RIGHT function extracts a specified number of characters from the end (right side) of a text string.

### Syntax

`=RIGHT(text,[num_chars])`

Arguments:

- `text`: Original text or cell reference.
- `num_chars`: Number of characters to extract.

### Examples

Suppose C2 contains:

`ORD20260045`

| Formula | Result |
|---|---|
| `=RIGHT(C2,5)` | 00045 |
| `=RIGHT(C2,4)` | 0045 |
| `=RIGHT(C2,2)` | 45 |
| `=RIGHT(C2)` | 5 |

### Business application

An order ID may contain a serial number at the end.

For example:

`ORD20260045`

The company can extract the last five characters:

`=RIGHT(C2,5)`

Result: `00045`

This can help separate the serial number from the rest of the order ID.

### Important observation: Leading zeros

RIGHT returns text.

Therefore, extracting `00045` preserves the leading zeros.

If you convert the result into a number, the leading zeros may disappear.

For identifiers, preserving zeros is often important.

---

# 4. MID Function

## Definition

The MID function extracts characters from any position within a text string.

Unlike LEFT and RIGHT, MID allows us to specify exactly where extraction should begin.

### Syntax

`=MID(text,start_num,num_chars)`

Arguments:

- `text`: Original text.
- `start_num`: Position where extraction begins.
- `num_chars`: Number of characters to extract.

### Understanding character positions

Consider:

`LAP-DELL-001`

| Character | L | A | P | - | D | E | L | L | - | 0 | 0 | 1 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |

Examples:

| Formula | Result |
|---|---|
| `=MID(A2,5,4)` | DELL |
| `=MID(A2,1,3)` | LAP |
| `=MID(A2,10,3)` | 001 |
| `=MID(A2,5,2)` | DE |

### Important: Position starts at 1

Excel counts characters starting from position 1, not position 0.

### Business application

Suppose a product SKU follows this structure:

`CATEGORY-BRAND-SERIAL`

The company wants to extract the brand name.

If every brand had exactly four characters, this would work:

`=MID(A2,5,4)`

However, this formula would fail for brands with different lengths.

Examples:

- LAP-DELL-001
- MOB-SAMS-002
- MON-LG-004
- TAB-APPLE-005

For `MON-LG-004`, the formula `=MID(A2,5,4)` returns `LG-0`, not `LG`.

Why?

Because Excel follows the specified character positions. It does not understand that the intended brand is only two characters long.

This introduces an important data-cleaning concept: delimiter-based extraction.

---

# 5. LEN Function

## Definition

The LEN function counts the total number of characters in a text string.

### Syntax

`=LEN(text)`

Argument:

- `text`: Text or cell reference whose character count is required.

### Examples

| Text | Formula | Result |
|---|---|---:|
| LAP-DELL-001 | `=LEN(A2)` | 12 |
| CUS2026125 | `=LEN(B2)` | 10 |
| ORD20260045 | `=LEN(C2)` | 11 |
| LG | `=LEN("LG")` | 2 |

### Important behaviour

LEN counts:

- Letters
- Numbers stored as text
- Spaces
- Hyphens
- Special characters

For example:

| Text | LEN result |
|---|---:|
| LAP-DELL | 8 |
| LAP DELL | 8 |
| LAP DELL followed by a trailing space | 9 |

A trailing space is still a character.

### Business application: ID validation

Suppose every customer ID must contain exactly 10 characters.

Formula:

`=IF(LEN(B2)=10,"Valid","Invalid")`

Logic:

1. LEN counts the characters in B2.
2. IF checks whether the count equals 10.
3. If TRUE, Excel returns Valid.
4. If FALSE, Excel returns Invalid.

Example:

| Customer ID | Length | Status |
|---|---:|---|
| CUS2026125 | 10 | Valid |
| CUS202612 | 9 | Invalid |
| CUS20261255 | 11 | Invalid |

**Limitation:** This formula checks only the length. It does not verify whether the ID contains the correct letters, numbers, or structure.

---

# 6. Delimiter-Based Extraction

## What is a delimiter?

A delimiter is a character used to separate different pieces of information.

Common delimiters include:

- Hyphen (-)
- Underscore (_)
- Space
- Comma (,)
- Slash (/)

Example:

`LAP-DELL-001`

The hyphens separate the category, brand, and serial number.

## Why do we need delimiter-based extraction?

Fixed-position extraction assumes that the information always occupies the same character positions.

But real business data is not always consistent.

Compare:

- LAP-DELL-001
- MON-LG-004
- TAB-APPLE-005

The brand names have different lengths.

Therefore, instead of assuming that the brand starts and ends at fixed positions, we can locate the hyphens.

This requires the FIND function, which is covered in Day 05.

### FIND function preview

Syntax:

`=FIND(find_text,within_text,[start_num])`

It returns the character position where the specified text is found.

For example:

`=FIND("-","LAP-DELL-001")`

Result: 4

The first hyphen is at position 4.

To find the second hyphen:

`=FIND("-","LAP-DELL-001",5)`

Result: 9

The optional third argument tells Excel where to begin searching.

## Extracting the brand using MID and FIND

Our formula:

`=MID($A2,FIND("-",$A2)+1,FIND("-",$A2,5)-(FIND("-",$A2)+1))`

Step-by-step:

1. Find the first hyphen: position 4.
2. Add 1 to get the starting position: 5.
3. Find the second hyphen: position 9.
4. Calculate the brand length: 9 - 5 = 4.
5. MID extracts four characters starting at position 5.

Result: `DELL`

### Improved formula using LET

Excel 2021 supports LET.

`=LET(first,FIND("-",$A2),second,FIND("-",$A2,first+1),MID($A2,first+1,second-first-1))`

LET allows us to assign names to intermediate calculations.

Here:

- first stores the position of the first hyphen.
- second stores the position of the second hyphen.
- MID extracts the text between them.

This formula works for:

| SKU | Extracted brand |
|---|---|
| LAP-DELL-001 | DELL |
| MOB-SAMS-002 | SAMS |
| MON-LG-004 | LG |
| TAB-APPLE-005 | APPLE |

This is more flexible than assuming every brand has four characters.

---

# 7. Practical Dataset

Enter the following dataset into Excel.

| Product SKU | Customer ID | Order ID |
|---|---|---|
| LAP-DELL-001 | CUS2026125 | ORD20260045 |
| MOB-SAMS-002 | CUS2026126 | ORD20260046 |
| KEY-LOGI-003 | CUS2026127 | ORD20260047 |
| MON-LG-004 | CUS2026128 | ORD20260048 |
| TAB-APPLE-005 | CUS2026129 | ORD20260049 |

Assume the data begins in A2:C6.

## Practical Exercise 1: LEFT

1. Extract the first three characters from every Product SKU.
2. Extract the first three characters from every Customer ID.
3. Extract the first three characters from every Order ID.
4. Extract the first seven characters from the first Product SKU.

## Practical Exercise 2: RIGHT

1. Extract the last three characters from every Product SKU.
2. Extract the last four characters from every Customer ID.
3. Extract the last five characters from every Order ID.
4. Extract the last three characters from the first Product SKU.

## Practical Exercise 3: MID

1. Extract DELL from the first Product SKU.
2. Extract SAMS from the second Product SKU.
3. Extract 2026 from the first Customer ID.
4. Extract 2026 from the first Order ID.

## Practical Exercise 4: LEN

1. Count the characters in every Product SKU.
2. Count the characters in every Customer ID.
3. Count the characters in every Order ID.
4. Display Valid if the Customer ID contains exactly 10 characters; otherwise display Invalid.

Formula for Question 4:

`=IF(LEN($B2)=10,"Valid","Invalid")`

## Practical Exercise 5: Combined Challenge

Using the product SKU dataset:

1. Extract the first three characters as the category.
2. Extract the last three characters as the serial number.
3. Count the total characters.
4. Extract the brand name using the two hyphens as delimiters.

---

# 8. Important Excel Reference Behaviour

During practical exercises, we used both relative and absolute references.

| Reference | Behaviour |
|---|---|
| A2 | Column and row can change |
| $A2 | Column locked; row can change |
| A$2 | Row locked; column can change |
| $A$2 | Both column and row locked |

Examples:

`=RIGHT($A2,3)`

When copied down, the reference changes to `$A3`, `$A4`, and so on.

`=RIGHT($A$2,3)`

When copied down or across, the reference remains `$A$2`.

This is useful when building reusable extraction formulas.

---

# 9. Common Mistakes and Misunderstandings

### Mistake 1: Incorrect character position

`=MID(A2,4,4)` does not extract DELL from LAP-DELL-001.

The correct formula is:

`=MID(A2,5,4)`

### Mistake 2: Confusing RIGHT with numeric extraction

RIGHT returns text, not a numeric value.

For example, `=RIGHT(C2,5)` returns `00045`, preserving leading zeros.

### Mistake 3: Assuming every text value has the same structure

`=MID(A2,5,4)` works for DELL but not for LG or APPLE.

Use delimiter-based extraction when text lengths vary.

### Mistake 4: Forgetting spaces

LEN counts spaces, including trailing spaces.

A value that visually looks correct may contain extra spaces.

### Mistake 5: Thinking LEN validates the entire ID

LEN checks character count, not the correctness of the ID's format.

A 10-character incorrect ID can still return Valid.

### Mistake 6: Confusing fixed-position and delimiter-based extraction

Fixed-position extraction uses known character positions.

Delimiter-based extraction finds separators and uses their positions to determine what to extract.

---

# 10. Quick Revision Sheet

| Function | Main purpose | Syntax |
|---|---|---|
| LEFT | Extract from beginning | `=LEFT(text,num_chars)` |
| RIGHT | Extract from end | `=RIGHT(text,num_chars)` |
| MID | Extract from a specific position | `=MID(text,start_num,num_chars)` |
| LEN | Count characters | `=LEN(text)` |
| FIND | Locate text within another text | `=FIND(find_text,within_text,[start_num])` |
| LET | Name intermediate calculations | `=LET(name,value,calculation)` |

## Final Understanding

- LEFT extracts characters from the beginning.
- RIGHT extracts characters from the end.
- MID extracts characters from a specified position.
- LEN counts characters.
- FIND helps locate separators.
- LET makes complex formulas easier to read and maintain.

**The most important lesson:** Text extraction is not just about memorising formulas. It is about understanding how business identifiers are structured and choosing an extraction method that remains reliable when the data changes.

---

**Week 4 – Day 03 Status: Completed**

Next topic: **Day 04 – Text Cleaning and Formatting**

Functions:
- TRIM
- CLEAN
- UPPER
- LOWER
- PROPER

Objective: Learn how to clean inconsistent text, remove unwanted characters, and standardise business datasets before analysis.