# Week 4 – Day 04: Text Cleaning and Formatting in Excel

**Duration:** 2 Hours  
**Software:** Microsoft Excel 2021

## Learning Objectives

By the end of this lesson, you should be able to:

1. Remove unnecessary spaces using TRIM.
2. Remove non-printable characters using CLEAN.
3. Standardise text capitalization using UPPER, LOWER, and PROPER.
4. Combine multiple text-cleaning functions.
5. Handle imported data containing hidden characters.
6. Prepare inconsistent customer databases for business analysis.
7. Preserve original data while creating cleaned columns.

---

# 1. Introduction to Text Cleaning

## 1.1 What is Text Cleaning?

Text cleaning is the process of identifying and correcting unwanted inconsistencies in text data.

These inconsistencies may include:

- Leading spaces.
- Trailing spaces.
- Multiple spaces between words.
- Inconsistent capitalization.
- Non-printable characters.
- Hidden characters imported from external sources.

### Why does text cleaning exist?

Business data frequently comes from multiple sources:

- Customer registration forms.
- E-commerce websites.
- CRM systems.
- Excel and CSV files.
- External databases.
- Websites and PDFs.

Different systems may store the same information differently.

For example:

| Record | Customer Name |
|---|---|
| 1 | Rahul Kumar |
| 2 | RAHUL KUMAR |
| 3 | rahul kumar |
| 4 | Rahul Kumar followed by spaces |
| 5 | Rahul followed by multiple spaces, then Kumar |

A human can recognise that these records may represent the same person.

However, Excel functions and data-analysis operations may encounter inconsistencies when comparing these values.

### Business impact

Unclean text can cause:

- Incorrect customer counts.
- Incomplete SUMIF and COUNTIF results.
- Failed lookup operations.
- Duplicate-looking customer records.
- Inconsistent branch and city reports.
- Problems when combining datasets from different sources.

**The objective is to make text consistent without destroying meaningful information.**

---

# 2. TRIM Function

## 2.1 Simple Definition

TRIM removes unnecessary standard spaces from a text string.

It handles:

1. Leading spaces.
2. Trailing spaces.
3. Repeated spaces between words.

It preserves one standard space between words.

### Syntax

`=TRIM(text)`

Argument:

- `text`: The text value or cell reference that needs cleaning.

## 2.2 Understanding Different Types of Spaces

### A. Leading Spaces

Leading spaces appear before the actual text.

Example:

`   Rahul Kumar`

Formula:

`=TRIM(A2)`

Result:

`Rahul Kumar`

### B. Trailing Spaces

Trailing spaces appear after the actual text.

Example:

`Rahul Kumar   `

Formula:

`=TRIM(A2)`

Result:

`Rahul Kumar`

### C. Repeated Internal Spaces

Repeated spaces appear between words.

Example:

`Rahul     Kumar`

Formula:

`=TRIM(A2)`

Result:

`Rahul Kumar`

## 2.3 How TRIM Works

Suppose A2 contains:

`   Rahul     Kumar   `

Excel performs the following:

1. Removes leading spaces.
2. Reduces repeated internal standard spaces to one.
3. Removes trailing spaces.
4. Returns the cleaned text.

Result:

`Rahul Kumar`

## 2.4 Business Application

Suppose a company has branch records:

| Original Branch |
|---|
| Dhanbad |
| Dhanbad followed by one space |
| Space followed by Dhanbad |
| Dhanbad followed by multiple spaces |

These values may look identical, but unnecessary spaces can affect matching and grouping.

Formula:

`=TRIM(A2)`

This helps standardise branch names before performing business analysis.

## 2.5 Important Limitation

TRIM primarily handles the normal ASCII space character, character code 32.

It does not reliably remove non-breaking spaces, which are represented by character code 160.

These can commonly appear in copied website or imported data.

We will handle these using SUBSTITUTE and CHAR later in this lesson.

---

# 3. CLEAN Function

## 3.1 Simple Definition

CLEAN removes non-printable characters from text.

These characters may not be visible, but they can affect how text is displayed and processed.

### Syntax

`=CLEAN(text)`

Argument:

- `text`: The original text or cell reference.

## 3.2 Why Does CLEAN Exist?

When importing information from external sources, text may contain unwanted control characters.

Examples include:

- Line-feed characters.
- Carriage returns.
- Other non-printable control characters.

These characters may enter Excel through:

- External database exports.
- Text files.
- Website data.
- Imported reports.
- Copied information from other applications.

CLEAN helps remove many of these characters.

## 3.3 Understanding CHAR(10)

Excel uses character codes to represent certain characters.

One important example is:

`CHAR(10)`

It represents a line-feed character.

We can create a test value using:

`="Rahul"&CHAR(10)&"Kumar"`

This inserts a line break between Rahul and Kumar.

Now apply:

`=CLEAN(A2)`

Result:

`RahulKumar`

Notice that the line break is removed, but Excel does not automatically insert a normal space.

This is an important distinction.

CLEAN removes the unwanted character; it does not understand that the character represented a word separator.

## 3.4 Replacing a Line Break Instead of Removing It

If we want to preserve the separation between words, use SUBSTITUTE.

Syntax:

`=SUBSTITUTE(text,old_text,new_text,[instance_num])`

Example:

`=SUBSTITUTE(A2,CHAR(10)," ")`

This replaces the line break with an ordinary space.

Result:

`Rahul Kumar`

### Business Application

Suppose a customer database contains names imported with line breaks.

Removing the line break without replacing it could join two words.

Replacing it with a space preserves the intended name structure.

---

# 4. UPPER Function

## 4.1 Simple Definition

UPPER converts all alphabetic characters in a text string into uppercase.

### Syntax

`=UPPER(text)`

Argument:

- `text`: Original text or cell reference.

## 4.2 Examples

| Original Text | Formula | Result |
|---|---|---|
| Rahul Kumar | `=UPPER(A2)` | RAHUL KUMAR |
| dhanbad | `=UPPER(A3)` | DHANBAD |
| laptop | `=UPPER(A4)` | LAPTOP |
| ord20260045 | `=UPPER(A5)` | ORD20260045 |

## 4.3 Why Does UPPER Exist?

Businesses often receive text from multiple sources with inconsistent capitalization.

For example:

- dhanbad
- Dhanbad
- DHANBAD

UPPER converts these into a consistent uppercase format.

### Business Applications

UPPER is useful for standardising:

- Branch codes.
- Product codes.
- Department identifiers.
- Transaction references.
- Category labels.

Example:

`=UPPER(TRIM(A2))`

This removes unnecessary spaces and converts the remaining text into uppercase.

---

# 5. LOWER Function

## 5.1 Simple Definition

LOWER converts all alphabetic characters in a text string into lowercase.

### Syntax

`=LOWER(text)`

## 5.2 Examples

| Original Text | Formula | Result |
|---|---|---|
| RAHUL KUMAR | `=LOWER(A2)` | rahul kumar |
| Dhanbad | `=LOWER(A3)` | dhanbad |
| SALES@COMPANY.COM | `=LOWER(A4)` | sales@company.com |

## 5.3 Why Does LOWER Exist?

Different systems may store the same information using different capitalization.

LOWER provides a consistent lowercase representation.

### Business Applications

LOWER can be useful when standardising:

- Email addresses.
- Usernames.
- Text-based identifiers.
- Imported text categories.

Example:

`=LOWER(TRIM(A2))`

This first removes unnecessary spaces and then converts the text into lowercase.

### Important Observation

LOWER changes the capitalization of letters, not the actual information.

For ordinary business email processing, lowercase is commonly used as a standard representation. However, email-address technical rules can distinguish the local part in certain cases.

---

# 6. PROPER Function

## 6.1 Simple Definition

PROPER capitalises the first letter of each word and converts the remaining letters into lowercase.

### Syntax

`=PROPER(text)`

## 6.2 Examples

| Original Text | Formula | Result |
|---|---|---|
| RAHUL KUMAR | `=PROPER(A2)` | Rahul Kumar |
| rahul kumar | `=PROPER(A3)` | Rahul Kumar |
| dHANBAD | `=PROPER(A4)` | Dhanbad |
| AMIT SHARMA | `=PROPER(A5)` | Amit Sharma |

## 6.3 Why Does PROPER Exist?

Customer-facing business reports should have readable and consistent names.

Imagine a customer database containing:

- RAHUL KUMAR
- rahul kumar
- Rahul Kumar

PROPER helps standardise the presentation.

### Business Applications

- Customer name formatting.
- Employee name formatting.
- City and location names.
- Supplier and vendor names.

## 6.4 Important Limitation

PROPER does not understand every naming convention.

Examples:

| Original | PROPER Result | Preferred Format |
|---|---|---|
| mcdonald | Mcdonald | McDonald |
| iPhone | Iphone | iPhone |
| p.o. box | P.O. Box | P.O. Box |

Therefore, PROPER is useful for general standardisation, but certain names and brands may require manual correction or special rules.

---

# 7. Combining Text Cleaning Functions

In real-world data cleaning, one function is often insufficient.

A dataset may contain:

- Extra spaces.
- Hidden characters.
- Inconsistent capitalization.
- Imported line breaks.

Combining functions allows us to handle multiple problems in one formula.

## 7.1 TRIM + PROPER

Suppose A2 contains:

`   RAHUL     KUMAR   `

Formula:

`=PROPER(TRIM(A2))`

Execution order:

1. TRIM removes unnecessary spaces.
2. PROPER standardises capitalization.

Result:

`Rahul Kumar`

## 7.2 CLEAN + TRIM

Suppose A2 contains unnecessary spaces and non-printable control characters.

Formula:

`=TRIM(CLEAN(A2))`

Execution order:

1. CLEAN removes supported non-printable characters.
2. TRIM removes unnecessary standard spaces.

Important: If CLEAN removes a line break between two words, the words may join together.

Use SUBSTITUTE to preserve the separation when needed.

## 7.3 CLEAN + TRIM + UPPER

Suppose a branch name contains extra spaces, inconsistent capitalization, and imported control characters.

Formula:

`=UPPER(TRIM(CLEAN(A2)))`

Execution order:

1. CLEAN removes supported non-printable characters.
2. TRIM removes unnecessary spaces.
3. UPPER converts the remaining text to uppercase.

Example:

| Original | Result |
|---|---|
| dhanbad | DHANBAD |
| RANCHI followed by spaces | RANCHI |
| bokaro | BOKARO |

## 7.4 CLEAN + SUBSTITUTE + TRIM + PROPER

Suppose a customer name contains a line break.

Original:

`Rahul` + line break + `Kumar`

Formula:

`=PROPER(TRIM(SUBSTITUTE(CLEAN(A2),CHAR(10)," ")))`

Execution order:

1. CLEAN removes supported non-printable characters.
2. SUBSTITUTE replaces the line break with a normal space.
3. TRIM removes unnecessary spaces.
4. PROPER standardises capitalization.

Result:

`Rahul Kumar`

### Alternative Formula: Your Original Approach

The following formula is also correct for a text value where the relevant unwanted character is CHAR(10):

`=PROPER(SUBSTITUTE(TRIM(A2),CHAR(10)," "))`

Execution order:

1. TRIM removes unnecessary standard spaces.
2. SUBSTITUTE replaces CHAR(10) with a normal space.
3. PROPER standardises capitalization.

This works because TRIM does not remove CHAR(10).

The choice of formula depends on what types of unwanted characters are present.

**Important lesson:** Function order matters. One function can remove information that another function needs.

---

# 8. Handling Non-Breaking Spaces — CHAR(160)

## 8.1 What Is a Non-Breaking Space?

A non-breaking space looks like an ordinary space but is represented by a different character code.

Normal space:

`CHAR(32)`

Non-breaking space:

`CHAR(160)`

Non-breaking spaces may enter Excel through:

- Websites.
- PDFs.
- HTML content.
- External data exports.
- Copying and pasting information.

## 8.2 Why Does It Create Problems?

TRIM primarily handles standard spaces.

CLEAN does not remove CHAR(160).

Therefore, a non-breaking space may remain even after applying TRIM or CLEAN.

## 8.3 Creating a Test Value

Formula:

`="Dhanbad"&CHAR(160)`

Now test:

**Test 1:**

`=TRIM(A2)`

TRIM may leave the non-breaking space.

**Test 2:**

`=CLEAN(A2)`

CLEAN does not remove CHAR(160).

**Test 3:**

`=SUBSTITUTE(A2,CHAR(160),"")`

This removes the non-breaking space.

**Test 4:**

`=TRIM(SUBSTITUTE(CLEAN(A2),CHAR(160)," "))`

This:

1. Removes supported non-printable characters.
2. Replaces non-breaking spaces with normal spaces.
3. Removes unnecessary standard spaces.

Result:

`Dhanbad`

### Important Formula

For imported website data:

`=TRIM(SUBSTITUTE(CLEAN(A2),CHAR(160)," "))`

For customer names:

`=PROPER(TRIM(SUBSTITUTE(CLEAN(A2),CHAR(160)," ")))`

---

# 9. Practical Project — Customer Database Cleaning

## Business Scenario

An e-commerce company has received customer information from multiple sources.

The database contains inconsistent:

- Customer names.
- City names.
- Branch names.
- Spaces.
- Capitalization.

Your task is to prepare a clean dataset for reporting.

## Step 1: Create the worksheet

Create a worksheet named:

`Day04_Cleaning`

Enter the following dataset starting from A1.

| Customer ID | Customer Name | City | Branch |
|---|---|---|---|
| CUS001 | `  RAHUL   KUMAR  ` | ` dhanbad ` | `DHANBAD` |
| CUS002 | `priya sharma` | `RANCHI  ` | ` ranchi` |
| CUS003 | `  AMIT   VERMA` | `BOKARO` | ` bokaro ` |
| CUS004 | `SNEHA SINGH  ` | ` jamshedpur ` | `JAMSHEDPUR` |
| CUS005 | `  pooja   gupta ` | `PATNA` | ` patna ` |
| CUS006 | `KARAN MEHTA` | ` dhanbad  ` | `RANCHI` |
| CUS007 | `  ANJALI DAS` | `bokaro ` | ` BOKARO` |
| CUS008 | `rohit kumar  ` | ` RANCHI` | `ranchi ` |

## Step 2: Create cleaning columns

Add the following headings:

| Column | Heading |
|---|---|
| A | Customer ID |
| B | Original Customer Name |
| C | Original City |
| D | Original Branch |
| E | Cleaned Customer Name |
| F | Cleaned City |
| G | Cleaned Branch |

Preserve columns A–D.

We will use columns E–G for cleaned results.

## Step 3: Clean Customer Names

In E2:

`=PROPER(TRIM(B2))`

Expected result:

`Rahul Kumar`

Copy the formula down to E9.

## Step 4: Clean City Names

In F2:

`=PROPER(TRIM(C2))`

Expected result:

`Dhanbad`

Copy the formula down to F9.

## Step 5: Standardise Branch Names

In G2:

`=UPPER(TRIM(D2))`

Expected result:

`DHANBAD`

Copy the formula down to G9.

## Step 6: Verify Results

| Customer ID | Cleaned Customer Name | Cleaned City | Cleaned Branch |
|---|---|---|---|
| CUS001 | Rahul Kumar | Dhanbad | DHANBAD |
| CUS002 | Priya Sharma | Ranchi | RANCHI |
| CUS003 | Amit Verma | Bokaro | BOKARO |
| CUS004 | Sneha Singh | Jamshedpur | JAMSHEDPUR |
| CUS005 | Pooja Gupta | Patna | PATNA |
| CUS006 | Karan Mehta | Dhanbad | RANCHI |
| CUS007 | Anjali Das | Bokaro | BOKARO |
| CUS008 | Rohit Kumar | Ranchi | RANCHI |

---

# 10. Practical Project — Imported Data Problems

Now introduce hidden characters to simulate external data imports.

## Step 1: Create a Line Break

In an empty cell:

`="  Rahul"&CHAR(10)&"Kumar  "`

This creates:

- Leading spaces.
- A line break.
- A trailing space.

## Step 2: Test CLEAN

`=CLEAN(A2)`

Observe how the line break disappears.

Result:

`RahulKumar`

## Step 3: Test TRIM + CLEAN

`=TRIM(CLEAN(A2))`

Observe that the words remain joined.

## Step 4: Test PROPER + TRIM + CLEAN

`=PROPER(TRIM(CLEAN(A2)))`

Result:

`RahulKumar`

## Step 5: Preserve the Word Boundary

`=PROPER(SUBSTITUTE(TRIM(A2),CHAR(10)," "))`

Result:

`Rahul Kumar`

This demonstrates why the correct order of functions matters.

---

# 11. Professional Data Cleaning Workflow

A professional analyst should follow a consistent workflow.

### Step 1: Preserve Raw Data

Never unnecessarily overwrite the original imported dataset.

### Step 2: Identify Inconsistencies

Look for:

- Extra spaces.
- Hidden characters.
- Different capitalization.
- Inconsistent naming formats.

### Step 3: Apply Cleaning Formulas

Use the appropriate functions based on the problem.

### Step 4: Create Separate Cleaned Columns

Keep original and cleaned values separate.

### Step 5: Verify Results

Check whether:

- Customer names remain meaningful.
- City names are consistent.
- Branch names follow the selected standard.
- Hidden characters have been handled.
- Important information has not been accidentally removed.

### Step 6: Use Cleaned Data for Analysis

Use the cleaned columns for:

- PivotTables.
- SUMIF and SUMIFS.
- COUNTIF and COUNTIFS.
- Lookup operations.
- Customer segmentation.
- Business reporting.

---

# 12. Common Mistakes and Misunderstandings

| Mistake | Explanation |
|---|---|
| Expecting TRIM to remove every invisible character | TRIM primarily handles normal spaces. |
| Expecting CLEAN to remove all Unicode characters | CLEAN has limitations with Unicode characters. |
| Assuming CLEAN preserves word separation | It removes control characters without automatically replacing them with spaces. |
| Using PROPER for every brand name | Some brands have special capitalization rules. |
| Using UPPER when proper case is required | UPPER capitalises every alphabetic character. |
| Overwriting original data | Preserve raw data and create cleaned columns. |
| Assuming cleaned text is automatically correct | Cleaning does not guarantee factual accuracy. |
| Ignoring CHAR(160) | Non-breaking spaces may survive TRIM and CLEAN. |

---

# 13. Formula Reference Sheet

| Function | Purpose | Syntax |
|---|---|---|
| TRIM | Removes unnecessary standard spaces | `=TRIM(text)` |
| CLEAN | Removes supported non-printable characters | `=CLEAN(text)` |
| UPPER | Converts text to uppercase | `=UPPER(text)` |
| LOWER | Converts text to lowercase | `=LOWER(text)` |
| PROPER | Capitalises the first letter of each word | `=PROPER(text)` |
| SUBSTITUTE | Replaces specified text | `=SUBSTITUTE(text,old_text,new_text)` |
| CHAR | Returns a character from a character code | `=CHAR(number)` |

### Important Combined Formulas

**Remove unnecessary spaces:**

`=TRIM(A2)`

**Remove non-printable characters:**

`=CLEAN(A2)`

**Standardise names:**

`=PROPER(TRIM(A2))`

**Standardise branch codes:**

`=UPPER(TRIM(A2))`

**Convert text to lowercase:**

`=LOWER(TRIM(A2))`

**Clean imported data containing non-breaking spaces:**

`=TRIM(SUBSTITUTE(CLEAN(A2),CHAR(160)," "))`

**Clean customer names containing line breaks:**

`=PROPER(TRIM(SUBSTITUTE(CLEAN(A2),CHAR(10)," ")))`

---

# 14. Quick Revision

### TRIM
Removes unnecessary standard spaces while preserving one space between words.

### CLEAN
Removes supported non-printable characters.

### UPPER
Converts all alphabetic characters into uppercase.

### LOWER
Converts all alphabetic characters into lowercase.

### PROPER
Capitalises the first letter of each word.

### SUBSTITUTE
Replaces a specified character or text with another value.

### CHAR
Returns a character using its character code.

---

# Final Takeaway

Text cleaning is essential because inconsistent text can cause incorrect matching, grouping, counting, and reporting.

Remember:

- TRIM handles unnecessary spaces.
- CLEAN handles certain non-printable characters.
- UPPER, LOWER, and PROPER standardise capitalization.
- SUBSTITUTE replaces unwanted characters.
- The order of functions matters.

**Professional principle:** Preserve raw data, clean it in separate columns, verify the results, and only then use the cleaned data for business analysis.

---

**Week 4 – Day 04: Completed**

**Next Lesson — Day 05: Finding, Searching and Replacing Text**

Topics:
1. FIND
2. SEARCH
3. SUBSTITUTE
4. REPLACE
5. Case-sensitive vs case-insensitive searching
6. Dynamic text extraction and replacement
7. Practical business data-cleaning exercises