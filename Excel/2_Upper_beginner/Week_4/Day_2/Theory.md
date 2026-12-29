# WEEK 4 — DAY 02
# SUMPRODUCT AND ADVANCED CONDITIONAL ANALYSIS

## 1. Introduction to SUMPRODUCT

### 1.1 Simple Definition

`SUMPRODUCT` is an Excel function that multiplies corresponding values from one or more arrays and then adds the resulting products.

In simple words, it performs multiplication and addition together.

### 1.2 Why does SUMPRODUCT exist?

In business analysis, we frequently need to calculate:

- Total sales revenue.
- Total purchase value.
- Inventory valuation.
- Conditional revenue.
- Weighted averages.
- Number of records satisfying multiple conditions.

We could perform these calculations using additional columns and separate formulas. However, SUMPRODUCT allows us to perform many of these operations directly.

For example, a retailer wants to calculate total revenue from products sold at different quantities and prices.

Instead of calculating revenue for every transaction separately, SUMPRODUCT can calculate the total directly.

### 1.3 Syntax

```excel
=SUMPRODUCT(array1,[array2],[array3],...)
```

**Arguments:**

- `array1`: First range or array.
- `array2`: Second range or array (optional).
- `array3`: Additional arrays (optional).

The arrays should have compatible dimensions.

### 1.4 Basic Working Example

| Product | Units Sold | Selling Price |
|---|---:|---:|
| Laptop | 5 | 40,000 |
| Mouse | 20 | 500 |
| Keyboard | 10 | 1,200 |
| Laptop | 2 | 42,000 |
| Mouse | 15 | 600 |

To calculate total revenue:

```excel
=SUMPRODUCT(B2:B6,C2:C6)
```

Calculation:

```text
(5 × 40,000)
+ (20 × 500)
+ (10 × 1,200)
+ (2 × 42,000)
+ (15 × 600)
```

Result:

**₹3,03,000**

The function performs the multiplication for each corresponding row and adds the results.

---

## 2. Understanding SUMPRODUCT Operators

SUMPRODUCT becomes particularly powerful when combined with logical conditions.

Two important operators are:

| Operator | Meaning | Logical application |
|---|---|---|
| `*` | Multiplication | AND |
| `+` | Addition | OR |

### 2.1 Multiplication (*) — AND Condition

AND means that all specified conditions must be TRUE.

Example:

Calculate Laptop revenue where units sold are greater than 2.

```excel
=SUMPRODUCT((A2:A6="Laptop")*(B2:B6>2)*B2:B6*C2:C6)
```

**How Excel evaluates it:**

First condition:

```excel
A2:A6="Laptop"
```

Result:

```text
{TRUE,FALSE,FALSE,TRUE,FALSE}
```

Second condition:

```excel
B2:B6>2
```

Result:

```text
{TRUE,TRUE,TRUE,FALSE,TRUE}
```

Excel treats TRUE as 1 and FALSE as 0 in this multiplication.

| Product | Units | Laptop? | Units > 2? | Combined |
|---|---:|---:|---:|---:|
| Laptop | 5 | 1 | 1 | 1 |
| Mouse | 20 | 0 | 1 | 0 |
| Keyboard | 10 | 0 | 1 | 0 |
| Laptop | 2 | 1 | 0 | 0 |
| Mouse | 15 | 0 | 1 | 0 |

Only the first transaction qualifies.

Calculation:

```text
5 × 40,000 = ₹2,00,000
```

Result: **₹2,00,000**

### 2.2 Addition (+) — OR Condition

OR means that at least one condition must be TRUE.

Example:

Calculate revenue from Laptop OR Mouse.

```excel
=SUMPRODUCT(((A2:A6="Laptop")+(A2:A6="Mouse"))*B2:B6*C2:C6)
```

Calculation:

- Laptop revenue = ₹2,84,000
- Mouse revenue = ₹19,000

Result: **₹3,03,000**

### 2.3 Important Difference Between AND and OR

| Formula logic | Meaning |
|---|---|
| `A*B` | A AND B |
| `A+B` | A OR B |
| `A*(B+C)` | A AND (B OR C) |
| `(A*B)+C` | (A AND B) OR C |

**Parentheses matter.**

Consider:

```excel
(A="Laptop")*((B>2)+(C=42000))
```

This means:

Laptop AND (Units greater than 2 OR Selling Price equal to ₹42,000).

But:

```excel
((A="Laptop")*(B>2))+(C=42000)
```

means:

(Laptop AND Units greater than 2) OR Selling Price equal to ₹42,000.

The second formula can include non-Laptop transactions if their price is ₹42,000.

### 2.4 Important OR Condition Warning

When using addition for OR conditions, overlapping conditions can produce 2 instead of 1.

For example, if a row satisfies both conditions:

```text
1 + 1 = 2
```

That row could be counted twice.

To avoid this when counting unique qualifying rows, use:

```excel
=SUMPRODUCT(--(((A2:A6="Laptop")+(A2:A6="Keyboard"))>0))
```

This converts any positive combined result into 1.

---

## 3. SUMPRODUCT for Conditional Counting

### 3.1 Definition

Conditional counting means counting records that satisfy one or more specified conditions.

Normally, Excel provides:

- COUNTIF
- COUNTIFS

SUMPRODUCT provides another approach, particularly useful when conditions require more flexible array calculations.

### 3.2 Counting with One Condition

Question: How many transactions have more than 10 units sold?

```excel
=SUMPRODUCT(--(B2:B6>10))
```

Expected result: **2**

Why?

| Units Sold | Condition | Numeric Value |
|---:|---|---:|
| 5 | FALSE | 0 |
| 20 | TRUE | 1 |
| 10 | FALSE | 0 |
| 2 | FALSE | 0 |
| 15 | TRUE | 1 |

SUMPRODUCT adds:

```text
0 + 1 + 0 + 0 + 1 = 2
```

### 3.3 The Double Unary Operator (--)

An important practical observation in Excel 2021:

The following formula may return 0 in some Excel environments:

```excel
=SUMPRODUCT((B2:B6>10))
```

However, the following formula explicitly converts logical values into numbers:

```excel
=SUMPRODUCT(--(B2:B6>10))
```

The double unary operator performs numeric conversion:

| Logical value | After `--` |
|---|---:|
| TRUE | 1 |
| FALSE | 0 |

This makes the numeric array explicit.

**Recommended practice:** When using SUMPRODUCT for counting logical conditions, use `--` to explicitly convert the TRUE/FALSE array into numbers.

### 3.4 Counting with Multiple AND Conditions

Question: Count Laptop transactions where selling price is greater than ₹40,000.

```excel
=SUMPRODUCT(--(A2:A6="Laptop"),--(C2:C6>40000))
```

Alternatively:

```excel
=SUMPRODUCT((A2:A6="Laptop")*(C2:C6>40000))
```

Expected result: **1**

Only the Laptop transaction with a selling price of ₹42,000 qualifies.

### 3.5 Counting with OR Conditions

Question: Count transactions involving Laptop OR Keyboard.

```excel
=SUMPRODUCT(--(((A2:A6="Laptop")+(A2:A6="Keyboard"))>0))
```

Expected result: **3**

### 3.6 SUMPRODUCT versus COUNTIF and COUNTIFS

| Function | Main purpose |
|---|---|
| COUNT | Counts numeric cells |
| COUNTA | Counts non-empty cells |
| COUNTBLANK | Counts blank cells |
| COUNTIF | Counts using one condition |
| COUNTIFS | Counts using multiple AND conditions |
| SUMPRODUCT | Flexible conditional counting and array calculations |

Use COUNTIF and COUNTIFS for straightforward counting. Use SUMPRODUCT when your analysis requires more complex logical combinations or calculations.

---

## 4. SUMPRODUCT for Conditional Revenue Analysis

### 4.1 Business Problem

A retail company wants to calculate revenue from Laptop transactions only.

Revenue is:

```text
Units Sold × Selling Price
```

Formula:

```excel
=SUMPRODUCT((A2:A6="Laptop")*B2:B6*C2:C6)
```

Expected calculation:

```text
(5 × 40,000) + (2 × 42,000)
```

Result: **₹2,84,000**

### 4.2 Multiple Conditions

Question: Calculate Laptop revenue where units sold are greater than 2.

```excel
=SUMPRODUCT((A2:A6="Laptop")*(B2:B6>2)*B2:B6*C2:C6)
```

Result: **₹2,00,000**

Question: Calculate revenue from Keyboard OR Mouse.

```excel
=SUMPRODUCT(((A2:A6="Keyboard")+(A2:A6="Mouse"))*B2:B6*C2:C6)
```

Result: **₹31,000**

Question: Calculate Laptop revenue where units sold are greater than 2 OR selling price equals ₹42,000.

```excel
=SUMPRODUCT((A2:A6="Laptop")*((B2:B6>2)+(C2:C6=42000))*B2:B6*C2:C6)
```

Result: **₹2,84,000**

---

## 5. Weighted Average Using SUMPRODUCT

### 5.1 Simple Definition

A weighted average is an average where different values contribute according to their respective weights.

Unlike a simple average, every observation does not necessarily have equal importance.

### 5.2 Why Do We Need Weighted Average?

Consider a retailer selling laptops at different prices.

| Transaction | Units Sold | Selling Price |
|---|---:|---:|
| 1 | 5 | ₹40,000 |
| 2 | 2 | ₹42,000 |
| 3 | 3 | ₹38,000 |

A simple average would be:

```text
(40,000 + 42,000 + 38,000) / 3
= ₹40,000
```

However, this ignores the number of units sold in each transaction.

The first transaction contains five laptops, while the second contains only two.

Therefore, the average should account for the quantity sold.

### 5.3 Weighted Average Formula

```text
Weighted Average =
Sum of (Weight × Value) / Sum of Weights
```

Mathematically:

\[
\bar{x}_w=\frac{\sum w_ix_i}{\sum w_i}
\]

Where:

- \(w_i\) = Weight
- \(x_i\) = Value

In our example:

\[
=\frac{(5\times40000)+(2\times42000)+(3\times38000)}{5+2+3}
\]

\[
=\frac{398000}{10}
\]

Result: **₹39,800**

### 5.4 Excel Formula

Assuming:

- Column B = Units Sold
- Column C = Selling Price

```excel
=SUMPRODUCT(B2:B4,C2:C4)/SUM(B2:B4)
```

The numerator calculates total sales value.

The denominator calculates total units sold.

The result is the weighted average selling price.

### 5.5 Real-World Applications

Weighted averages are widely used in:

1. Retail: Average selling price based on quantities sold.
2. Finance: Average purchase price of investments.
3. Inventory: Average cost per unit.
4. Education: Final grades based on assessment weights.
5. Marketing: Weighted average campaign performance.

Example:

A company purchases:

- 100 units at ₹500.
- 200 units at ₹600.

Weighted average purchase cost:

\[
=\frac{(100\times500)+(200\times600)}{300}
\]

\[
=\boxed{₹566.67}
\]

A simple average would give ₹550, which would misrepresent the actual average purchase cost per unit.

---

## 6. Conditional Weighted Average

### 6.1 Definition

Conditional weighted average calculates a weighted average after filtering records according to specified conditions.

It combines:

- SUMPRODUCT
- Logical conditions
- Weighted average calculations

### 6.2 Business Scenario

A retail company wants to calculate the weighted average selling price of Laptop transactions in Dhanbad.

Dataset:

| Branch | Product | Units | Selling Price |
|---|---|---:|---:|
| Dhanbad | Laptop | 5 | ₹40,000 |
| Ranchi | Mouse | 20 | ₹500 |
| Dhanbad | Laptop | 2 | ₹42,000 |
| Bokaro | Laptop | 3 | ₹38,000 |
| Ranchi | Laptop | 4 | ₹41,000 |
| Dhanbad | Mouse | 10 | ₹600 |
| Bokaro | Laptop | 2 | ₹39,000 |

Assume:

- Column A = Branch
- Column B = Product
- Column C = Units
- Column D = Selling Price

### 6.3 Step-by-Step Calculation

First, identify qualifying records:

| Branch | Product | Units | Selling Price |
|---|---|---:|---:|
| Dhanbad | Laptop | 5 | ₹40,000 |
| Dhanbad | Laptop | 2 | ₹42,000 |

Total sales value:

\[
(5\times40000)+(2\times42000)=₹284000
\]

Total units:

\[
5+2=7
\]

Weighted average:

\[
=\frac{284000}{7}
\]

Result: **₹40,571.43**

### 6.4 Excel Formula — Complete Calculation

```excel
=SUMPRODUCT((A2:A8="Dhanbad")*(B2:B8="Laptop")*C2:C8*D2:D8)/SUMPRODUCT((A2:A8="Dhanbad")*(B2:B8="Laptop")*C2:C8)
```

### 6.5 Understanding the Numerator

```excel
=SUMPRODUCT((A2:A8="Dhanbad")*(B2:B8="Laptop")*C2:C8*D2:D8)
```

This calculates the sales value of qualifying Laptop transactions in Dhanbad.

Result: ₹2,84,000.

### 6.6 Understanding the Denominator

```excel
=SUMPRODUCT((A2:A8="Dhanbad")*(B2:B8="Laptop")*C2:C8)
```

This calculates the total units sold for qualifying Laptop transactions in Dhanbad.

Result: 7.

### 6.7 Error Handling with IFERROR

If no transaction satisfies the conditions, the denominator may become zero.

That can produce a `#DIV/0!` error.

To handle this:

```excel
=IFERROR(
SUMPRODUCT((A2:A8="Dhanbad")*(B2:B8="Laptop")*C2:C8*D2:D8)/
SUMPRODUCT((A2:A8="Dhanbad")*(B2:B8="Laptop")*C2:C8),
"No Transaction")
```

This displays a meaningful message instead of an error.

**Professional practice:** Use IFERROR when a missing qualifying record is a legitimate possibility. However, don't use it to hide unexpected calculation errors during development.

---

## 7. Advanced Practical Analysis

Using the same seven-row dataset, we performed four business calculations.

### Q1. Weighted Average Selling Price of Laptops in Ranchi

Formula:

```excel
=IFERROR(
SUMPRODUCT((A2:A8="Ranchi")*(B2:B8="Laptop")*C2:C8*D2:D8)/
SUMPRODUCT((A2:A8="Ranchi")*(B2:B8="Laptop")*C2:C8),
"No Transaction")
```

Calculation:

\[
\frac{4\times41000}{4}
\]

Result: **₹41,000**

### Q2. Weighted Average Selling Price of Laptops in Bokaro

Formula:

```excel
=IFERROR(
SUMPRODUCT((A2:A8="Bokaro")*(B2:B8="Laptop")*C2:C8*D2:D8)/
SUMPRODUCT((A2:A8="Bokaro")*(B2:B8="Laptop")*C2:C8),
"No Transaction")
```

Calculation:

\[
=\frac{(3\times38000)+(2\times39000)}{3+2}
\]

Result: **₹38,400**

### Q3. Weighted Average Selling Price of All Products in Dhanbad

Formula:

```excel
=IFERROR(
SUMPRODUCT((A2:A8="Dhanbad")*C2:C8*D2:D8)/
SUMPRODUCT((A2:A8="Dhanbad")*C2:C8),
"No Transaction")
```

Calculation:

Total sales value = ₹2,90,000.

Total units sold = 17.

\[
=\frac{290000}{17}
\]

Result: **₹17,058.82**

Notice that we removed the Product condition because all products must be included.

### Q4. Dhanbad Laptop Weighted Average Where Units Sold Are Greater Than 2

Formula:

```excel
=IFERROR(
SUMPRODUCT((A2:A8="Dhanbad")*(B2:B8="Laptop")*(C2:C8>2)*C2:C8*D2:D8)/
SUMPRODUCT((A2:A8="Dhanbad")*(B2:B8="Laptop")*(C2:C8>2)*C2:C8),
"No Transaction")
```

Only the first Dhanbad Laptop transaction qualifies.

\[
=\frac{5\times40000}{5}
\]

Result: **₹40,000**

---

## 8. Important Concepts and Common Mistakes

### Mistake 1: Using AND instead of OR

Incorrect for Laptop OR Mouse:

```excel
=SUMPRODUCT((A2:A6="Laptop")*(A2:A6="Mouse"))
```

This requires the same cell to contain both values simultaneously.

Correct:

```excel
=SUMPRODUCT((A2:A6="Laptop")+(A2:A6="Mouse"))
```

### Mistake 2: Forgetting Parentheses

These are different:

```excel
A*(B+C)
```

```excel
(A*B)+C
```

Always group conditions according to the actual business requirement.

### Mistake 3: Forgetting the Double Unary Operator

For conditional counting, a useful formula is:

```excel
=SUMPRODUCT(--(B2:B6>10))
```

The double unary explicitly converts logical values to numbers.

### Mistake 4: Using the Wrong Comparison Operator

| Operator | Meaning |
|---|---|
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |
| `=` | Equal to |
| `<>` | Not equal to |

For example:

`B2:B6>2` excludes 2.

`B2:B6>=2` includes 2.

### Mistake 5: Applying Conditions Only to the Numerator

In conditional weighted averages, the numerator and denominator must use the same filtering conditions.

Incorrect logic:

```text
Filtered Sales Value / Total Units of All Products
```

Correct logic:

```text
Filtered Sales Value / Filtered Units
```

### Mistake 6: Confusing Weighted Average with Simple Average

Simple average:

```text
Sum of values / Number of values
```

Weighted average:

```text
Sum of (Value × Weight) / Sum of Weights
```

They answer different business questions.

### Mistake 7: Ignoring Data Types

If values are stored as text instead of numbers, comparisons and arithmetic can behave unexpectedly.

Use:

```excel
=ISNUMBER(B2)
```

to check whether a cell contains a numeric value.

### Mistake 8: Ignoring Array Dimensions

The corresponding arrays should have compatible dimensions.

For example, this is incorrect:

```excel
=SUMPRODUCT(A2:A6,B2:B10)
```

The ranges contain different numbers of rows.

Use matching ranges.

---

## 9. Practical Formula Reference Sheet

| Business requirement | Formula |
|---|---|
| Total revenue | `=SUMPRODUCT(B2:B6,C2:C6)` |
| Conditional revenue | `=SUMPRODUCT((A2:A6="Laptop")*B2:B6*C2:C6)` |
| AND conditions | `=SUMPRODUCT((A2:A6="Laptop")*(B2:B6>2))` |
| OR conditions | `=SUMPRODUCT((A2:A6="Laptop")+(A2:A6="Mouse"))` |
| Conditional count | `=SUMPRODUCT(--(B2:B6>10))` |
| Multiple-condition count | `=SUMPRODUCT(--(A2:A6="Laptop"),--(C2:C6>40000))` |
| Overall weighted average | `=SUMPRODUCT(B2:B6,C2:C6)/SUM(B2:B6)` |
| Conditional weighted average | `=SUMPRODUCT((A2:A6="Laptop")*B2:B6*C2:C6)/SUMPRODUCT((A2:A6="Laptop")*B2:B6)` |
| Error-handled calculation | `=IFERROR(calculation,"No Transaction")` |

---

## 10. Day 02 Learning Outcomes

By completing this lesson, you should be able to:

1. Understand the purpose and working of SUMPRODUCT.
2. Calculate revenue using multiple arrays.
3. Apply AND and OR conditions.
4. Combine multiple logical conditions.
5. Count records using SUMPRODUCT.
6. Understand numeric conversion using `--`.
7. Calculate overall weighted averages.
8. Calculate conditional weighted averages.
9. Use IFERROR to handle missing qualifying records.
10. Apply SUMPRODUCT to practical retail and business-analysis problems.

## 11. Quick Revision

**SUMPRODUCT:** Multiplies corresponding array values and adds the results.

**AND:** Use multiplication `*` between logical conditions.

**OR:** Use addition `+` between logical conditions, while checking for overlapping conditions.

**Conditional counting:** Use `--` to explicitly convert TRUE/FALSE into 1/0.

**Weighted average:** Divide the sum of value multiplied by weight by the sum of weights.

**Conditional weighted average:** Apply the same conditions to both the numerator and denominator.

**IFERROR:** Provides a controlled output when a calculation returns an error.

---

## Final Concept to Remember

SUMPRODUCT is not just a function for multiplying and adding numbers.

It is a flexible analytical tool that allows an analyst to combine numerical calculations with logical filtering.

In practical business environments, this means you can calculate revenue, count qualifying transactions, evaluate product performance, and determine weighted selling prices without necessarily creating additional helper columns.

The real skill is not memorising the formula. It is understanding the business question, identifying the qualifying records, and translating that logic into Excel operations.