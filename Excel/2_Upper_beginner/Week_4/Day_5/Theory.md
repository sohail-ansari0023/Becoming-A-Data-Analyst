# WEEK 4 — DAY 05
# Finding, Searching and Replacing Text in Excel

**Duration:** 2 Hours  
**Software:** Microsoft Excel 2021  
**Level:** Intermediate  
**Topic:** FIND, SEARCH, SUBSTITUTE, REPLACE and Combined Text Functions

---

# 1. Introduction to Text Searching and Replacing

In business datasets, text is rarely perfectly organised.

Consider a company's customer database:

| Customer ID | Email | Branch | Product Code |
|---|---|---|---|
| CUS-2026-001 | rahul@gmail.com | Dhanabd | LAP-DELL-001 |
| CUS-2026-002 | PRIYA@YAHOO.COM | RANCHI | MOB-SAMSUNG-002 |
| CUS-2026-003 | amit@gmail.com | Dhanbad | MON-LG-004 |

An analyst may need to:

- Find a particular word inside a cell.
- Identify the position of a separator.
- Search for email domains.
- Correct spelling inconsistencies.
- Replace specific characters in customer IDs.
- Extract information from structured product codes.
- Standardise inconsistent business records.

Excel provides four important functions for these operations:

| Function | Primary purpose |
|---|---|
| FIND | Locate text, case-sensitive |
| SEARCH | Locate text, case-insensitive |
| SUBSTITUTE | Replace specific text |
| REPLACE | Replace characters based on position |

The important distinction is that FIND and SEARCH locate text, whereas SUBSTITUTE and REPLACE modify text.

# 2. FIND Function

## 2.1 Simple definition

FIND returns the character position at which a specified piece of text begins inside another text string.

It is case-sensitive.

**Syntax:**

```excel
=FIND(find_text,within_text,[start_num])
```

| Argument | Meaning |
|---|---|
| find_text | Text you want to locate |
| within_text | Text or cell containing the search |
| start_num | Optional position from which searching begins |

## 2.2 How FIND works

Suppose A2 contains:

`LAP-DELL-001`

Character positions:

| Character | L | A | P | - | D | E | L | L | - | 0 | 0 | 1 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |

**Example 1: Find the first hyphen**

```excel
=FIND("-",A2)
```

Result: `4`

**Example 2: Find the second hyphen**

```excel
=FIND("-",A2,5)
```

Result: `9`

The third argument tells Excel to begin searching from position 5.

**Example 3: Find a customer's surname**

Suppose B2 contains:

`Rahul Kumar`

```excel
=FIND("Kumar",B2)
```

Result: `7`

The surname begins at the seventh character.

## 2.3 Case sensitivity

Suppose A2 contains:

`LAP-DELL-001`

```excel
=FIND("D",A2)
```

Result: `5`

But:

```excel
=FIND("d",A2)
```

Result: `#VALUE!`

Why?

FIND distinguishes between uppercase and lowercase letters.

You can convert the text before searching:

```excel
=FIND("d",LOWER(A2))
```

Result: `5`

This makes the search effectively case-insensitive for this example.

## 2.4 Business applications of FIND

- Locating separators in product SKUs.
- Identifying the position of a hyphen in customer IDs.
- Extracting surnames or specific words.
- Finding specific uppercase or lowercase codes.
- Identifying the boundaries of structured identifiers.

**Example:** An e-commerce company uses product IDs such as `LAP-DELL-001`. FIND helps locate the separators so the category, brand and serial number can be extracted separately.

# 3. SEARCH Function

## 3.1 Simple definition

SEARCH locates the position of specific text inside another text string.

Unlike FIND, SEARCH is not case-sensitive and supports wildcard characters.

**Syntax:**

```excel
=SEARCH(find_text,within_text,[start_num])
```

The arguments are identical to FIND.

## 3.2 Case-insensitive searching

Suppose A2 contains:

`rahul@gmail.com`

Both formulas work:

```excel
=SEARCH("gmail",A2)
```

```excel
=SEARCH("GMAIL",A2)
```

Result for both: `7`

SEARCH treats uppercase and lowercase letters as equivalent.

## 3.3 Wildcard characters

SEARCH supports two important wildcard characters.

### Asterisk (*)

Represents any number of characters, including zero characters.

Example:

```excel
=SEARCH("Rah*",A2)
```

If A2 contains `Rahul Kumar`, the result is `1`.

### Question mark (?)

Represents exactly one character.

Example:

```excel
=SEARCH("R?hul",A2)
```

If A2 contains `Rahul Kumar`, the result is `1`.

The question mark matches exactly one character between R and hul.

## 3.4 Searching email domains

Suppose the following emails are stored in column E:

| Email |
|---|
| rahul@gmail.com |
| PRIYA@YAHOO.COM |
| amit@gmail.com |
| sneha@outlook.com |
| karan@gmail.com |

Find Gmail:

```excel
=SEARCH("gmail",E2)
```

Find the @ symbol:

```excel
=SEARCH("@",E2)
```

Find the Yahoo domain:

```excel
=SEARCH("@yahoo.com",E3)
```

## 3.5 Combining SEARCH with ISNUMBER

SEARCH returns a number when the text is found and an error when it is not.

ISNUMBER checks whether the result is numeric.

Example:

```excel
=ISNUMBER(SEARCH("gmail.com",E2))
```

Possible results:

- TRUE: Gmail domain found.
- FALSE: Gmail domain not found.

Combine this with IF:

```excel
=IF(ISNUMBER(SEARCH("gmail.com",E2)),"Gmail","Other")
```

For multiple providers, use IFS:

```excel
=IFS(
ISNUMBER(SEARCH("gmail",$B2)),"Gmail",
ISNUMBER(SEARCH("yahoo",$B2)),"Yahoo",
ISNUMBER(SEARCH("outlook",$B2)),"Outlook",
TRUE,"Other"
)
```

This is useful for classifying customer records according to their email providers.

# 4. FIND vs SEARCH

Both functions locate text and return its position, but they behave differently.

| Feature | FIND | SEARCH |
|---|---|---|
| Case-sensitive | Yes | No |
| Wildcards | No | Yes |
| Returns position | Yes | Yes |
| Optional starting position | Yes | Yes |
| Main purpose | Exact case-sensitive search | Flexible text search |

### When should you use FIND?

Use FIND when uppercase and lowercase differences matter.

Example:

```excel
=FIND("D",A2)
```

### When should you use SEARCH?

Use SEARCH when the text might appear in different capitalisation.

Example:

```excel
=SEARCH("gmail",A2)
```

**Remember:** FIND and SEARCH locate text; they do not extract or replace it.

# 5. SUBSTITUTE Function

## 5.1 Simple definition

SUBSTITUTE replaces specific text within a text string with different text.

It searches for the actual text you specify, rather than relying on character positions.

**Syntax:**

```excel
=SUBSTITUTE(text,old_text,new_text,[instance_num])
```

| Argument | Meaning |
|---|---|
| text | Original text or cell reference |
| old_text | Text to replace |
| new_text | Replacement text |
| instance_num | Optional occurrence to replace |

## 5.2 Basic replacement

Suppose A2 contains:

`Dhanabd Branch`

We want to correct the spelling.

```excel
=SUBSTITUTE(A2,"Dhanabd","Dhanbad")
```

Result:

`Dhanbad Branch`

## 5.3 Replacing every occurrence

Suppose A3 contains:

`Laptop-Laptop-Laptop`

```excel
=SUBSTITUTE(A3,"Laptop","Computer")
```

Result:

`Computer-Computer-Computer`

If the fourth argument is omitted, every matching occurrence is replaced.

## 5.4 Replacing a particular occurrence

Replace only the first occurrence:

```excel
=SUBSTITUTE(A3,"Laptop","Computer",1)
```

Result:

`Computer-Laptop-Laptop`

Replace only the second occurrence:

```excel
=SUBSTITUTE(A3,"Laptop","Computer",2)
```

Result:

`Laptop-Computer-Laptop`

Replace only the third occurrence:

```excel
=SUBSTITUTE(A3,"Laptop","Computer",3)
```

Result:

`Laptop-Laptop-Computer`

The fourth argument controls which occurrence is replaced.

## 5.5 Business applications

SUBSTITUTE is particularly useful for:

- Correcting spelling inconsistencies.
- Standardising branch names.
- Replacing incorrect product abbreviations.
- Removing unwanted words.
- Cleaning imported customer information.
- Standardising descriptions and labels.

Example:

```excel
=SUBSTITUTE(A2,"SAMS","SAMSUNG")
```

Original:

`MOB-SAMS-002`

Result:

`MOB-SAMSUNG-002`

# 6. REPLACE Function

## 6.1 Simple definition

REPLACE replaces a specified number of characters starting at a particular position.

Unlike SUBSTITUTE, it does not search for a particular word.

It works using character positions.

**Syntax:**

```excel
=REPLACE(old_text,start_num,num_chars,new_text)
```

| Argument | Meaning |
|---|---|
| old_text | Original text |
| start_num | Position where replacement begins |
| num_chars | Number of characters to remove |
| new_text | Replacement text |

## 6.2 Step-by-step example

Suppose A2 contains:

`CUS-2026-001`

We want to change 2026 to 2027.

Character positions:

| Character | C | U | S | - | 2 | 0 | 2 | 6 | - | 0 | 0 | 1 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |

The year begins at position 5 and contains four characters.

Formula:

```excel
=REPLACE(A2,5,4,"2027")
```

Result:

`CUS-2027-001`

## 6.3 Another example

Original product ID:

`MOB-SAMS-002`

Replace SAMS with LG.

```excel
=REPLACE(A3,5,4,"LG")
```

Result:

`MOB-LG-002`

Four characters are removed and two new characters are inserted.

## 6.4 Business applications

REPLACE can be used to:

- Update years in customer IDs.
- Modify fixed-length product codes.
- Replace specific sections of invoice numbers.
- Correct structured identifiers.
- Modify fixed-position codes.

# 7. SUBSTITUTE vs REPLACE

This is one of the most important distinctions in this lesson.

| Basis | SUBSTITUTE | REPLACE |
|---|---|---|
| Method | Searches for specific text | Uses character positions |
| Requires old text | Yes | No |
| Requires start position | No | Yes |
| Requires number of characters | No | Yes |
| Occurrence control | Optional instance number | Controlled by start position |
| Typical use | Correcting words and abbreviations | Modifying structured IDs |

Consider:

`LAP-DELL-001`

Replace DELL with HP.

Using SUBSTITUTE:

```excel
=SUBSTITUTE(A2,"DELL","HP")
```

Using REPLACE:

```excel
=REPLACE(A2,5,4,"HP")
```

Both return:

`LAP-HP-001`

However, the underlying logic is different.

**Practical rule:**

- Know the text you want to replace? Use SUBSTITUTE.
- Know the position and length of the characters? Use REPLACE.

# 8. Combining Text Functions

Individual functions become much more powerful when combined.

A data analyst rarely uses only one function to solve a complicated text-cleaning problem.

## 8.1 SEARCH + MID

**Purpose:** Extract text between separators when the text length is variable.

Suppose product IDs are:

| Product ID |
|---|
| LAP-DELL-001 |
| MOB-SAMSUNG-002 |
| MON-LG-004 |
| TAB-APPLE-005 |
| KEY-LOGITECH-006 |

We want to extract the brand.

The brand is located between the first and second hyphens.

A fixed MID formula will not work reliably because brand lengths vary.

Use:

```excel
=MID(A2,SEARCH("-",A2)+1,SEARCH("-",A2,SEARCH("-",A2)+1)-SEARCH("-",A2)-1)
```

### Understanding the formula

For `LAP-DELL-001`:

1. `SEARCH("-",A2)` returns 4.
2. Add 1 to find the starting position: 5.
3. `SEARCH("-",A2,SEARCH("-",A2)+1)` finds the second hyphen: 9.
4. Calculate the number of characters: 9 − 4 − 1 = 4.
5. MID extracts four characters beginning at position 5.

Result: `DELL`

For `MOB-SAMSUNG-002`, the same formula returns `SAMSUNG`.

For `MON-LG-004`, it returns `LG`.

The formula adapts to different brand lengths.

### More readable version using LET

Excel 2021 supports LET.

```excel
=LET(
first,SEARCH("-",A2),
second,SEARCH("-",A2,first+1),
MID(A2,first+1,second-first-1)
)
```

LET stores intermediate results in named variables.

This avoids repeating the same SEARCH expressions.

## 8.2 FIND + LEFT

**Purpose:** Extract everything before a separator.

Suppose A2 contains:

`LAP-DELL-001`

We want the category `LAP`.

Formula:

```excel
=LEFT(A2,FIND("-",A2)-1)
```

Explanation:

1. FIND locates the first hyphen at position 4.
2. Subtract 1 because the hyphen should not be included.
3. LEFT extracts the first three characters.

Result: `LAP`

## 8.3 SUBSTITUTE + TRIM

**Purpose:** Remove unwanted text and clean unnecessary spaces.

Suppose A2 contains:

`   Dhanbad   Branch   `

Formula:

```excel
=TRIM(SUBSTITUTE(A2,"Branch",""))
```

Explanation:

1. SUBSTITUTE removes the word Branch.
2. TRIM removes unnecessary leading, trailing and repeated standard spaces.

Result:

`Dhanbad`

## 8.4 Combining functions for structured identifiers

You can combine REPLACE with SEARCH to modify a section without hardcoding its position.

Example:

`CUS-2026-001`

```excel
=REPLACE(A2,SEARCH("-",A2)+1,4,"2027")
```

SEARCH locates the first hyphen, and REPLACE modifies the four characters following it.

Result:

`CUS-2027-001`

# 9. Integrated Business Practical — Customer and Product Database

This practical combines all the functions covered in Day 05.

### Original dataset

| Customer ID | Customer Email | Branch | Product Code |
|---|---|---|---|
| CUS-2026-001 | rahul@gmail.com | Dhanabd | LAP-DELL-001 |
| CUS-2026-002 | PRIYA@YAHOO.COM | RANCHI | MOB-SAMSUNG-002 |
| CUS-2026-003 | amit@gmail.com | Dhanbad | MON-LG-004 |
| CUS-2026-004 | sneha@OUTLOOK.COM | ranchi | TAB-APPLE-005 |
| CUS-2026-005 | karan@gmail.com | Dhanabd | KEY-LOGITECH-006 |

Additional columns:

- E: Email Provider
- F: Cleaned Branch
- G: Customer Year
- H: Product Category
- I: Product Brand
- J: Updated Customer ID
- K: Email Check

## 9.1 Email Provider

```excel
=IFS(
ISNUMBER(SEARCH("gmail",$B2)),"Gmail",
ISNUMBER(SEARCH("yahoo",$B2)),"Yahoo",
ISNUMBER(SEARCH("outlook",$B2)),"Outlook",
TRUE,"Other"
)
```

This classifies the email provider regardless of capitalisation.

## 9.2 Cleaned Branch

```excel
=PROPER(TRIM(SUBSTITUTE(CLEAN($C2),"Dhanabd","Dhanbad")))
```

This:
- Removes non-printable characters.
- Corrects the Dhanabd spelling.
- Removes unnecessary standard spaces.
- Standardises capitalisation.

Expected output:

| Original | Cleaned |
|---|---|
| Dhanabd | Dhanbad |
| RANCHI | Ranchi |
| Dhanbad | Dhanbad |
| ranchi | Ranchi |
| Dhanabd | Dhanbad |

## 9.3 Customer Year

```excel
=MID($A2,FIND("-",$A2)+1,FIND("-",$A2,FIND("-",$A2)+1)-(FIND("-",$A2)+1))
```

This extracts the year between the first and second hyphens.

Result: `2026`

A shorter LET version:

```excel
=LET(
first,FIND("-",$A2),
second,FIND("-",$A2,first+1),
MID($A2,first+1,second-first-1)
)
```

## 9.4 Product Category

```excel
=LEFT($D2,FIND("-",$D2)-1)
```

Expected results:

- LAP
- MOB
- MON
- TAB
- KEY

## 9.5 Product Brand

```excel
=MID($D2,SEARCH("-",$D2)+1,SEARCH("-",$D2,SEARCH("-",$D2)+1)-(SEARCH("-",$D2)+1))
```

Expected results:

- DELL
- SAMSUNG
- LG
- APPLE
- LOGITECH

The formula works with variable-length brand names.

## 9.6 Updated Customer ID

```excel
=REPLACE($A2,SEARCH("-",$A2)+1,4,"2027")
```

Expected results:

- CUS-2027-001
- CUS-2027-002
- CUS-2027-003
- CUS-2027-004
- CUS-2027-005

## 9.7 Email Check

```excel
=IF(AND(
ISNUMBER(SEARCH("@",$B2)),
ISNUMBER(SEARCH(".",$B2,SEARCH("@",$B2)+1))
),"Valid","Invalid")
```

This checks whether:
1. An @ symbol exists.
2. A period occurs after the @ symbol.

**Important limitation:** This is a basic format check, not complete email validation. It does not guarantee that the email address exists or can receive messages.

# 10. Common Mistakes and Misunderstandings

### Mistake 1: Confusing FIND with SEARCH

FIND is case-sensitive; SEARCH is not.

### Mistake 2: Forgetting to subtract 1

Incorrect:

```excel
=LEFT(A2,FIND("-",A2))
```

This includes the hyphen.

Correct:

```excel
=LEFT(A2,FIND("-",A2)-1)
```

### Mistake 3: Incorrect start position

When locating the second hyphen, searching from position 5 works for `LAP-DELL-001`, but it is not universally reliable.

A dynamic approach is better:

```excel
=SEARCH("-",A2,SEARCH("-",A2)+1)
```

### Mistake 4: Confusing SUBSTITUTE and REPLACE

SUBSTITUTE searches for specific text. REPLACE uses character positions.

### Mistake 5: Using a fixed MID length

A fixed extraction length may work for DELL but fail for SAMSUNG or LOGITECH.

Use FIND or SEARCH to calculate the required length dynamically.

### Mistake 6: Treating a basic email check as complete validation

Checking for @ and a period is not enough to guarantee an email address is valid.

### Mistake 7: Forgetting case handling in data cleaning

SUBSTITUTE matches the specified text. For consistent results, inspect capitalisation and use suitable text-cleaning functions.

# 11. Formula Reference Sheet

| Function | Syntax | Purpose |
|---|---|---|
| FIND | `=FIND(find_text,within_text,[start_num])` | Case-sensitive search |
| SEARCH | `=SEARCH(find_text,within_text,[start_num])` | Case-insensitive search |
| SUBSTITUTE | `=SUBSTITUTE(text,old_text,new_text,[instance_num])` | Replace specific text |
| REPLACE | `=REPLACE(old_text,start_num,num_chars,new_text)` | Replace by position |
| LEFT | `=LEFT(text,[num_chars])` | Extract from beginning |
| MID | `=MID(text,start_num,num_chars)` | Extract from middle |
| RIGHT | `=RIGHT(text,[num_chars])` | Extract from end |
| TRIM | `=TRIM(text)` | Remove unnecessary standard spaces |
| CLEAN | `=CLEAN(text)` | Remove non-printable ASCII control characters |
| ISNUMBER | `=ISNUMBER(value)` | Check whether a value is numeric |
| SEARCH + MID | Combined formula | Extract variable-length text |
| FIND + LEFT | Combined formula | Extract text before a separator |

# 12. Real-World Business Applications

### E-commerce

- Extract product categories and brands from SKUs.
- Correct inconsistent product codes.
- Standardise product descriptions.

### Banking and Finance

- Extract years and account-type codes from structured references.
- Modify fixed-format transaction identifiers.
- Standardise imported transaction descriptions.

### Customer Relationship Management (CRM)

- Classify email providers.
- Clean customer and branch names.
- Extract customer identifiers.
- Detect basic formatting inconsistencies.

### Data Analytics

Text-cleaning functions are important before grouping and analysing data.

For example, if branch names contain:

- Dhanbad
- DHANBAD
- dhanbad
- Dhanabd

Excel may treat these as different categories in some analysis workflows.

Standardisation helps ensure that records are grouped consistently.

# 13. Quick Revision

1. FIND searches for text and is case-sensitive.
2. SEARCH searches without case sensitivity and supports wildcards.
3. SUBSTITUTE replaces specific matching text.
4. REPLACE replaces characters according to their positions.
5. MID + SEARCH can extract variable-length text between separators.
6. FIND + LEFT can extract text before a separator.
7. SUBSTITUTE + TRIM can help standardise inconsistent text.
8. Combined functions are especially useful for cleaning imported business datasets.

**The central idea:** A data analyst should not depend on fixed character positions when the structure can vary. Use searching functions to locate boundaries dynamically, then use extraction or replacement functions to perform the required operation.

---

**End of Week 4 — Day 05**

**Next lesson: Week 4 — Day 06: Joining and Converting Text**

Topics:
- CONCAT
- TEXTJOIN
- TEXT
- VALUE
- EXACT
- Combining multiple text and conversion functions
- Practical business reporting and data preparation
