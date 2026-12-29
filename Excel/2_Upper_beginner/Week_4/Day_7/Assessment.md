

# WEEK 4 — FINAL PRACTICAL ASSESSMENT

**Topic:** Conditional and Text Functions  
**Software:** Microsoft Excel 2021  
**Duration:** 2 Hours  
**Total Marks:** 100  
**Assessment Type:** 100% Practical

## 1. Assessment Overview

| Section | Topic | Marks |
|---|---|---:|
| A | Text Cleaning and Extraction | 20 |
| B | Searching and Replacing | 15 |
| C | Conditional Analysis | 15 |
| D | SUMPRODUCT Analysis | 15 |
| E | Joining and Converting Text | 15 |
| F | Business Reporting | 10 |
| G | Final Quality Control | 10 |
| **Total** | | **100** |

---

# SECTION A — TEXT CLEANING AND EXTRACTION

**Marks: 20**

### Dataset

Worksheet: `Week4_Assessment`

| Order_ID | Customer_Name | Branch_Raw | Product_SKU | Units |
|---|---|---|---|---:|
| ORD001 | `  RAHUL KUMAR  ` | DHANBAD | LAP-DELL-001 | 5 |
| ORD002 | Priya Sharma | `  ranchi  ` | MOB-SAMSUNG-002 | 8 |
| ORD003 | `  AMIT VERMA` | BOKARO | MON-LG-003 | 3 |
| ORD004 | SNEHA SINGH | `  patna  ` | TAB-APPLE-004 | 6 |
| ORD005 | Karan Gupta | JAMSHEDPUR | KEY-LOGITECH-005 | 10 |
| ORD006 | `  PRIYA SHARMA  ` | DHANBAD | MOB-ONEPLUS-006 | 4 |
| ORD007 | Rahul Kumar | `  RANCHI  ` | LAP-HP-007 | 2 |
| ORD008 | AMIT VERMA | BOKARO | MON-LG-008 | 7 |

### Tasks

Create five helper columns:

- Clean_Customer_Name
- Clean_Branch
- Product_Category
- Product_Brand
- Product_Serial

**Q1. Clean customer names — 4 marks**

Remove unnecessary spaces and standardise names using proper case.

**Q2. Standardise branch names — 4 marks**

Remove unnecessary spaces and standardise branch capitalisation.

**Q3. Extract product category — 4 marks**

Extract the characters before the first hyphen.

**Q4. Extract product brand — 4 marks**

Extract the brand between the first and second hyphens. The brand length varies.

**Q5. Extract product serial — 4 marks**

Extract the last three characters while preserving leading zeros.

### Correct formulas

```excel
F2 = PROPER(TRIM(CLEAN(B2)))

G2 = PROPER(TRIM(CLEAN(C2)))

H2 = LEFT(D2,3)

I2 = MID(D2,FIND("-",D2)+1,
     FIND("-",D2,FIND("-",D2)+1)-FIND("-",D2)-1)

J2 = RIGHT(D2,3)
```

### Expected results

| SKU | Category | Brand | Serial |
|---|---|---|---|
| LAP-DELL-001 | LAP | DELL | 001 |
| MOB-SAMSUNG-002 | MOB | SAMSUNG | 002 |
| MON-LG-003 | MON | LG | 003 |
| TAB-APPLE-004 | TAB | APPLE | 004 |
| KEY-LOGITECH-005 | KEY | LOGITECH | 005 |
| MOB-ONEPLUS-006 | MOB | ONEPLUS | 006 |
| LAP-HP-007 | LAP | HP | 007 |
| MON-LG-008 | MON | LG | 008 |

**Your score: 20/20**

All five formulas were correct.

---

# SECTION B — SEARCHING AND REPLACING

**Marks: 15**

### Dataset

Added email addresses in column K:

| Row | Email |
|---|---|
| 2 | rahul@gmail.com |
| 3 | priya@yahoo.com |
| 4 | amit@gmail.com |
| 5 | sneha@outlook.com |
| 6 | karan@gmail.com |
| 7 | priya@yahoo.com |
| 8 | amit@outlook.com |
| 9 | rahul@gmail.com |

### Tasks

**Q1. Email provider classification — 5 marks**

Identify Gmail, Yahoo, Outlook or Other using SEARCH and conditional functions.

Your formula:

```excel
=IFS(
 ISNUMBER(SEARCH("gmail",K2)),"Gmail",
 ISNUMBER(SEARCH("yahoo",K2)),"Yahoo",
 ISNUMBER(SEARCH("outlook",K2)),"Outlook",
 TRUE,"Other"
)
```

**Result:** Correct — 5/5.

**Q2. Branch spelling correction — 5 marks**

Correct the incorrect spelling `Dhanabd` to `Dhanbad` using SUBSTITUTE.

Your submitted formula:

```excel
=SUBSTITUTE(G2,"Dhanabad","Dhanbad")
```

Suggested corrected formula, assuming the raw branch is in C2:

```excel
=PROPER(TRIM(SUBSTITUTE(C2,"Dhanabd","Dhanbad")))
```

**Result:** 3/5 under the original marking.

**Assessment note:** The supplied dataset did not actually contain `Dhanabd`. The task therefore had a data inconsistency. The formula also referenced the cleaned column instead of the raw branch column.

**Q3. Update Order IDs — 5 marks**

Convert:

- ORD001 → ORD2027001
- ORD002 → ORD2027002

Your submitted formula:

```excel
=REPLACE(A2,4,0,2007)
```

Corrected formula:

```excel
=REPLACE(A2,4,0,"2027")
```

**Result:** 3/5 under the original marking. Your insertion position and zero-character replacement logic were correct; the year was incorrect.

**Your Section B score: 11/15**

---

# SECTION C — CONDITIONAL ANALYSIS

**Marks: 15**

### Dataset

Worksheet: `Conditional_Analysis`

| Order ID | Branch | Salesperson | Product | Revenue |
|---|---|---|---|---:|
| ORD001 | Dhanbad | Rahul | Laptop | 50000 |
| ORD002 | Ranchi | Priya | Mouse | 12000 |
| ORD003 | Bokaro | Amit | Laptop | 42000 |
| ORD004 | Dhanbad | Sneha | Keyboard | 18000 |
| ORD005 | Ranchi | Rahul | Laptop | 45000 |
| ORD006 | Bokaro | Priya | Mouse | 15000 |
| ORD007 | Dhanbad | Amit | Laptop | 55000 |
| ORD008 | Ranchi | Sneha | Keyboard | 22000 |
| ORD009 | Bokaro | Rahul | Laptop | 38000 |
| ORD010 | Dhanbad | Priya | Mouse | 10000 |

Three salesperson cells, C5, C8 and C11, were made blank.

### Q1. COUNTBLANK — 5 marks

Your formula:

```excel
=COUNTBLANK(C2:C11)
```

Expected result: **3**

### Q2. MAXIFS — 5 marks

Find Rahul's highest Laptop revenue.

Your formula:

```excel
=MAXIFS(E2:E11,C2:C11,"Rahul",D2:D11,"Laptop")
```

Expected result: **₹50,000**

### Q3. MINIFS — 5 marks

Find the lowest Dhanbad Laptop revenue.

Your formula:

```excel
=MINIFS(E2:E11,B2:B11,"Dhanbad",D2:D11,"Laptop")
```

Expected result: **₹50,000**

**Your Section C score: 15/15**

---

# SECTION D — SUMPRODUCT ANALYSIS

**Marks: 15**

### Dataset

Worksheet: `SUMPRODUCT_Analysis`

| Branch | Product | Units | Selling Price |
|---|---|---:|---:|
| Dhanbad | Laptop | 5 | 40000 |
| Ranchi | Mouse | 20 | 500 |
| Dhanbad | Laptop | 2 | 42000 |
| Bokaro | Laptop | 3 | 38000 |
| Ranchi | Laptop | 4 | 41000 |
| Dhanbad | Mouse | 10 | 600 |
| Bokaro | Laptop | 2 | 39000 |
| Dhanbad | Keyboard | 6 | 1200 |
| Ranchi | Keyboard | 8 | 1100 |
| Bokaro | Mouse | 15 | 550 |

### Q1. Conditional revenue — 5 marks

Calculate total revenue generated by Laptop sales in Dhanbad.

Your formula:

```excel
=SUMPRODUCT(
 (A2:A11="Dhanbad")*
 (B2:B11="Laptop")*
 C2:C11*
 D2:D11
)
```

Calculation:

\[
(5\times40000)+(2\times42000)
\]

**Expected result: ₹2,84,000**

### Q2. Conditional units — 5 marks

Calculate total units sold in Ranchi.

Your formula:

```excel
=SUMPRODUCT((A2:A11="Ranchi")*C2:C11)
```

Calculation:

\[
20+4+8=32
\]

**Expected result: 32 units**

### Q3. Conditional weighted average — 5 marks

Find the weighted average selling price of Laptop products in Bokaro.

Your formula:

```excel
=IFERROR(
 SUMPRODUCT((A2:A11="Bokaro")*(B2:B11="Laptop")*C2:C11*D2:D11)/
 SUMPRODUCT((A2:A11="Bokaro")*(B2:B11="Laptop")*C2:C11),
 "No Transaction"
)
```

Calculation:

\[
\frac{(3\times38000)+(2\times39000)}{3+2}
\]

\[
=\frac{192000}{5}
\]

**Expected result: ₹38,400**

**Your Section D score: 15/15**

---

# SECTION E — JOINING AND CONVERTING TEXT

**Marks: 15**

### Dataset

Worksheet: `Text_Reporting`

| Salesperson | Branch | Revenue | Target | Order ID |
|---|---|---:|---:|---|
| Rahul | Dhanbad | 125000 | 150000 | ORD2027001 |
| Priya | Ranchi | 98000 | 100000 | ORD2027002 |
| Amit | Bokaro | 145000 | 130000 | ORD2027003 |
| Sneha | Patna | 87000 | 95000 | ORD2027004 |
| Karan | Jamshedpur | 112000 | 120000 | ORD2027005 |

### Q1. CONCAT — 3 marks

Your formula:

```excel
=CONCAT(A2," - ",B2)
```

Expected result:

`Rahul - Dhanbad`

**Result: Correct.**

### Q2. TEXTJOIN — 3 marks

Your formula:

```excel
=TEXTJOIN(" | ",TRUE,A2,B2,E2)
```

Expected result:

`Rahul | Dhanbad | ORD2027001`

**Result: Correct.**

### Q3. TEXT — 3 marks

Your submitted formula:

```excel
=TEXT(C2,"₹00,000.00")
```

Improved formula:

```excel
=TEXT(C2,"₹##,##,##0.00")
```

Expected result:

`₹1,25,000.00`

**Result: 2/3**

### Q4. VALUE — 3 marks

Given the text `₹1,25,000`, your formula:

```excel
=VALUE(SUBSTITUTE(SUBSTITUTE(A8,"₹",""),",",""))
```

Expected numeric result: `125000`

**Result: Correct.**

### Q5. EXACT — 3 marks

Your submitted formula:

```excel
=EXACT(A2,A9)
```

Required comparison:

```excel
=EXACT(A2,"RAHUL")
```

Expected result: `FALSE`, because EXACT is case-sensitive.

**Result: 2/3**

**Your Section E score: 13/15**

---

# SECTION F — BUSINESS REPORTING

**Marks: 10**

Using the `Text_Reporting` dataset, three new columns were created:

- Achievement %
- Performance Status
- Business Report

### Q1. Achievement percentage — 3 marks

Your formula:

```excel
=C2/D2
```

Calculation:

\[
\frac{125000}{150000}=0.833333
\]

Expected percentage: **83.33%**

For TEXT-based percentage output:

```excel
=TEXT(C2/D2,"0.00%")
```

Your numerical formula was correct, and percentage formatting was correctly understood.

### Q2. Performance status — 3 marks

Your formula:

```excel
=IF(I2>=100%,"Target Achieved","Target Not Achieved")
```

Expected result: `Target Not Achieved`

### Q3. Business report — 4 marks

Your formula:

```excel
=CONCAT(
 A2,
 " generated revenue of ",
 TEXT(C2,"₹##,##0.00"),
 " against a target of ",
 TEXT(D2,"₹##,##0.00"),
 " (",
 TEXT(I2,"##%"),
 ")."
)
```

Recommended percentage format:

```excel
TEXT(I2,"0.00%")
```

Expected output:

`Rahul generated revenue of ₹1,25,000.00 against a target of ₹1,50,000.00 (83.33%).`

**Your Section F score: 10/10**

---

# SECTION G — FINAL QUALITY CONTROL

**Marks: 10**

### Dataset

Worksheet: `Final_QC`

| Customer ID | Customer Name | Email | Revenue |
|---|---|---|---:|
| CUS001 | `  RAHUL KUMAR  ` | rahul@gmail.com | 45000 |
| CUS002 | Priya Sharma | priya@yahoo.com | 0 |
| CUS003 | AMIT VERMA | amitgmail.com | 38000 |
| CUS004 | `  SNEHA SINGH` | sneha@outlook.com | 52000 |
| CUS005 | `Karan Gupta ` | karan@gmail.com | 0 |

### Q1. Clean customer names — 2 marks

Your formula:

```excel
=PROPER(TRIM(CLEAN(B2)))
```

Expected result: `Rahul Kumar`

### Q2. Email validation — 3 marks

Your formula:

```excel
=IF(
 AND(
  ISNUMBER(SEARCH("@",C2)),
  ISNUMBER(SEARCH(".",C2,SEARCH("@",C2)+1))
 ),
 "Valid",
 "Invalid"
)
```

Expected examples:

| Email | Result |
|---|---|
| rahul@gmail.com | Valid |
| priya@yahoo.com | Valid |
| amitgmail.com | Invalid |
| sneha@outlook.com | Valid |
| karan@gmail.com | Valid |

Note: This is a basic format check, not complete email validation.

### Q3. Revenue quality check — 2 marks

Your formula:

```excel
=IF(D2>0,"Revenue Recorded","Zero Revenue")
```

Expected results:

- Positive revenue → Revenue Recorded
- Zero revenue → Zero Revenue

### Q4. Final customer report — 3 marks

Your formula:

```excel
=TEXTJOIN(" | ",TRUE,E2,F2,G2)
```

Expected output:

`Rahul Kumar | Valid | Revenue Recorded`

Although the task suggested CONCAT, TEXTJOIN is a valid alternative and handles the separator more conveniently.

**Your Section G score: 10/10**

---

# 2. Final Assessment Results

| Section | Maximum Marks | Marks Obtained |
|---|---:|---:|
| A — Text Cleaning and Extraction | 20 | 20 |
| B — Searching and Replacing | 15 | 11 |
| C — Conditional Analysis | 15 | 15 |
| D — SUMPRODUCT Analysis | 15 | 15 |
| E — Joining and Converting Text | 15 | 13 |
| F — Business Reporting | 10 | 10 |
| G — Final Quality Control | 10 | 10 |
| **Total** | **100** | **94** |

## Final Score: 94/100

**Percentage: 94%**

## 3. Revision Checklist

### Conditional Functions
- [x] COUNTBLANK
- [x] MAXIFS
- [x] MINIFS
- [x] Multiple conditional criteria

### SUMPRODUCT
- [x] Conditional revenue
- [x] Conditional counting and summation
- [x] Multiple logical conditions
- [x] Weighted averages
- [x] Conditional weighted averages
- [x] IFERROR with calculations

### Text Extraction and Cleaning
- [x] LEFT
- [x] RIGHT
- [x] MID
- [x] LEN
- [x] FIND
- [x] SEARCH
- [x] TRIM
- [x] CLEAN
- [x] UPPER
- [x] LOWER
- [x] PROPER

### Text Replacement and Joining
- [x] SUBSTITUTE
- [x] REPLACE
- [x] CONCAT
- [x] TEXTJOIN

### Conversion and Validation
- [x] TEXT
- [x] VALUE
- [x] EXACT
- [x] Email format checking
- [x] Customer-data quality checks
- [x] Business report generation

## 4. Important Lessons from the Assessment

1. `REPLACE` can insert text by specifying zero characters to replace.
2. `TEXT` converts numbers into formatted text; it does not preserve numeric functionality.
3. Indian currency formatting requires appropriate digit grouping, such as `₹##,##,##0.00`.
4. `EXACT` is case-sensitive, unlike ordinary Excel equality comparisons.
5. `SUMPRODUCT` can perform conditional calculations without creating separate helper columns.
6. Weighted averages require dividing weighted totals by the sum of the corresponding weights.
7. Cleaning imported data requires attention to spaces, non-printable characters, inconsistent spelling and data types.
8. Business reporting often combines calculation, formatting and text functions.

---

**Week 4 Status: COMPLETED**

**Final Practical Assessment: 94/100**

Next curriculum stage: **Week 5 — Lookup and Reference Functions**.

