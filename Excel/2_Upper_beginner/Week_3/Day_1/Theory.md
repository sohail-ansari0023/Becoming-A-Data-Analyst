# Week 3 — Basic and Logical Formulas
## Day 01: Basic Formula Foundations

### 1. Understanding Excel Formulas

#### Definition

An Excel formula is an instruction that tells Excel to perform a calculation or evaluate a condition.

Every Excel formula must begin with an equal sign (`=`).

**Examples:**

```excel
=A1+B1
=B2*C2
=D2-E2
=A1>B1
```

#### Why do formulas exist?

Formulas automate calculations and reduce manual work.

Imagine a company has 10,000 sales transactions. Calculating every transaction manually would take considerable time and increase the possibility of errors.

Instead, we can write one formula and copy it down through all 10,000 records.

Excel automatically calculates the results using the relevant cell values.

#### Main components of a formula

| Component | Meaning | Example |
|---|---|---|
| Equal sign | Starts a formula | `=` |
| Cell reference | Refers to a cell | `A1` |
| Operator | Performs an operation | `+`, `-`, `*`, `/` |
| Constant | A fixed value | `100` |
| Function | A predefined calculation | `SUM()` |

**Formula vs Function**

A formula is an instruction created by the user. A function is a predefined operation provided by Excel.

For example:

```excel
=A1+A2+A3
```

This is a formula using arithmetic operators.

```excel
=SUM(A1:A3)
```

This is a formula using the built-in `SUM()` function.

---

### 2. Arithmetic Operators

#### Definition

Arithmetic operators are mathematical symbols used to perform calculations in Excel.

#### Main arithmetic operators

| Operator | Name | Example | Result |
|---|---|---|---:|
| `+` | Addition | `=10+5` | 15 |
| `-` | Subtraction | `=10-5` | 5 |
| `*` | Multiplication | `=10*5` | 50 |
| `/` | Division | `=10/5` | 2 |
| `^` | Exponentiation | `=2^3` | 8 |

#### Business applications

**A. Calculating Revenue**

Revenue is the amount generated from selling goods or services.

Formula:

\[
\text{Revenue}=\text{Quantity}\times\text{Unit Price}
\]

Example:

- Quantity sold = 5
- Unit price = ₹1,000

```excel
=B2*C2
```

Revenue = ₹5,000.

**B. Calculating Profit**

Profit is the amount remaining after subtracting costs from revenue.

\[
\text{Profit}=\text{Revenue}-\text{Total Cost}
\]

Example:

- Revenue = ₹90,000
- Total cost = ₹70,000

```excel
=D2-E2
```

Profit = ₹20,000.

**C. Calculating Profit Margin**

Profit margin measures how much profit a business earns relative to its revenue.

\[
\text{Profit Margin}=
\frac{\text{Profit}}{\text{Revenue}}\times100
\]

Example:

\[
\frac{20,000}{90,000}\times100=22.22\%
\]

Excel formula:

```excel
=F2/D2
```

Format the result as a percentage.

**Important distinction:**

Profit and profit margin are not the same.

- Profit measures the amount earned.
- Profit margin measures profit as a proportion of revenue.

---

### 3. Comparison Operators

#### Definition

Comparison operators compare two values and return a logical result:

- `TRUE`
- `FALSE`

They help Excel evaluate conditions.

#### Types of comparison operators

| Operator | Meaning | Example | Result |
|---|---|---|---|
| `=` | Equal to | `=10=10` | TRUE |
| `>` | Greater than | `=10>5` | TRUE |
| `<` | Less than | `=5<10` | TRUE |
| `>=` | Greater than or equal to | `=10>=10` | TRUE |
| `<=` | Less than or equal to | `=5<=10` | TRUE |
| `<>` | Not equal to | `=10<>5` | TRUE |

#### Business application: Employee Sales Target

Suppose a company sets a monthly sales target of ₹50,000 for every employee.

| Employee | Monthly Sales | Target |
|---|---:|---:|
| A | 65,000 | 50,000 |
| B | 42,000 | 50,000 |
| C | 50,000 | 50,000 |
| D | 75,000 | 50,000 |
| E | 35,000 | 50,000 |

To check whether an employee achieved the target:

```excel
=N2>=O2
```

Here:
- `N2` contains monthly sales.
- `O2` contains the sales target.
- `>=` checks whether sales are greater than or equal to the target.

Expected results:

| Employee | Result |
|---|---|
| A | TRUE |
| B | FALSE |
| C | TRUE |
| D | TRUE |
| E | FALSE |

**Why does Employee C receive TRUE?**

Because the operator `>=` includes equality. The employee has achieved exactly ₹50,000, so the target is considered achieved.

#### Understanding the `<>` operator

The `<>` operator means *not equal to*.

```excel
=N2<>O2
```

This checks whether monthly sales are different from the target.

| Employee | Monthly Sales | Target | Result |
|---|---:|---:|---|
| A | 65,000 | 50,000 | TRUE |
| B | 42,000 | 50,000 | TRUE |
| C | 50,000 | 50,000 | FALSE |
| D | 75,000 | 50,000 | TRUE |
| E | 35,000 | 50,000 | TRUE |

**Important:** `<>` does not mean below target. It means different from the target, whether higher or lower.

---

### 4. Operator Precedence

#### Definition

Operator precedence determines the order in which Excel performs mathematical operations within a formula.

Just like mathematics, Excel follows a specific calculation order.

#### Why does operator precedence exist?

Consider this formula:

```excel
=10+5*2
```

Should Excel calculate addition first or multiplication first?

Without a fixed order, the same expression could produce different answers.

Operator precedence provides a consistent calculation process.

#### General order of operations

| Priority | Operation | Example |
|---:|---|---|
| 1 | Parentheses | `(10+5)` |
| 2 | Negation | `-5` |
| 3 | Percentage | `20%` |
| 4 | Exponentiation | `2^3` |
| 5 | Multiplication and division | `10*5`, `10/5` |
| 6 | Addition and subtraction | `10+5`, `10-5` |
| 7 | Comparison | `A1>B1` |

**Important:** Multiplication and division have equal precedence. Excel evaluates them from left to right. Addition and subtraction also have equal precedence and are evaluated from left to right.

#### Practical examples

**Example 1: Multiplication before addition**

```excel
=10+5*2
```

Step-by-step:

1. Multiplication: 5 × 2 = 10
2. Addition: 10 + 10 = 20

Result = **20**

**Example 2: Parentheses change the order**

```excel
=(10+5)*2
```

Step-by-step:

1. Parentheses: 10 + 5 = 15
2. Multiplication: 15 × 2 = 30

Result = **30**

**Example 3: Division and multiplication**

```excel
=100/5*2
```

Excel evaluates from left to right:

1. 100 ÷ 5 = 20
2. 20 × 2 = 40

Result = **40**

Compare this with:

```excel
=100/(5*2)
```

1. Parentheses: 5 × 2 = 10
2. Division: 100 ÷ 10 = 10

Result = **10**

**Example 4: Exponentiation**

```excel
=2^3+4
```

1. Exponentiation: 2³ = 8
2. Addition: 8 + 4 = 12

Result = **12**

**Example 5: Percentage and discount calculation**

Suppose a product costs ₹100 and the company offers a 20% discount.

Incorrect approach:

```excel
=100-20%
```

This does not subtract 20% of ₹100. It subtracts the percentage value, 0.2.

Correct approach:

```excel
=100*(1-20%)
```

Step-by-step:

1. Calculate the remaining percentage: 1 − 20% = 80%.
2. Multiply the original price by 80%.
3. Final price = ₹100 × 80% = ₹80.

Result = **₹80**

#### Business application

Operator precedence is especially important when calculating:

- Discounts
- GST and other taxes
- Revenue after deductions
- Profit and profit margins
- Commission calculations
- Employee incentives

Using parentheses makes complex formulas easier to understand and reduces calculation mistakes.

---

### 5. Combining Multiple Conditions: Basic Understanding

Although the detailed study of logical functions comes later, it is important to understand why businesses sometimes need multiple conditions.

Consider a company that wants to identify employees whose monthly sales are between ₹40,000 and ₹70,000, including both boundaries.

Mathematically:

\[
40,000\leq\text{Sales}\leq70,000
\]

Excel does not support chained comparisons in this format:

```excel
=40000<=N2<=70000
```

Instead, we can use the `AND()` function:

```excel
=AND(N2>=40000,N2<=70000)
```

It checks two separate conditions:

1. Is sales greater than or equal to ₹40,000?
2. Is sales less than or equal to ₹70,000?

Both conditions must be TRUE.

#### Basic difference between AND and OR

**AND():** Every condition must be TRUE for the result to be TRUE.

**OR():** At least one condition must be TRUE for the result to be TRUE.

Example:

```excel
=AND(N2>=40000,N2<=70000)
```

```excel
=OR(N2>=40000,N2<=70000)
```

For this particular range example, OR will return TRUE for every numeric value because a value cannot be both below ₹40,000 and above ₹70,000 at the same time.

The detailed working, syntax, and business applications of `AND()` and `OR()` will be covered in Day 03.

---

### 6. Common Mistakes and Misunderstandings

| Mistake | Why it is wrong | Correct approach |
|---|---|---|
| Forgetting `=` | Excel may treat the entry as text | Start formulas with `=` |
| Hardcoding every calculation | Makes updates difficult | Use cell references |
| Confusing profit with margin | They measure different things | Use the appropriate formula |
| Treating `<>` as less than | It means not equal to | Use `<` for less than |
| Ignoring operator precedence | Can produce unexpected results | Understand calculation order |
| Assuming multiplication always happens before division | They have equal precedence | Evaluate left to right |
| Using chained comparisons | Excel does not support this syntax | Use `AND()` |
| Forgetting parentheses | Can change the intended calculation | Use parentheses to make the order explicit |

---

### 7. Practical Applications in Business and Data Analysis

The concepts covered in Day 01 are used in many real-world business situations.

| Business problem | Excel concept |
|---|---|
| Calculate product revenue | Multiplication |
| Calculate profit | Subtraction |
| Calculate profit margin | Division |
| Check employee sales targets | Comparison operators |
| Identify transactions with a specific value | Equality operator |
| Find values different from a target | Not equal operator |
| Calculate discounts | Percentages and parentheses |
| Calculate taxes and deductions | Arithmetic and precedence |
| Evaluate whether values fall within a range | Multiple conditions |

These are foundational operations for financial reporting, sales analysis, inventory management, payroll, and business performance evaluation.

---

### 8. Quick Revision

1. Every Excel formula starts with `=`.
2. Cell references allow formulas to update automatically when underlying data changes.
3. Arithmetic operators perform mathematical calculations.
4. Comparison operators return TRUE or FALSE.
5. `<>` means not equal to; it does not specifically mean less than.
6. Operator precedence determines the order of calculations.
7. Parentheses allow us to control the calculation order.
8. Multiplication and division have equal precedence and are evaluated from left to right.
9. `AND()` requires every condition to be TRUE.
10. `OR()` requires at least one condition to be TRUE.

**Day 01 — Final Learning Outcome**

After completing this lesson, you should be able to construct basic Excel formulas, perform arithmetic calculations, compare values, understand operator precedence, and recognize when a business problem requires multiple logical conditions.

**Next Lesson: Day 02 — IF Function**

We will learn how Excel can use logical conditions to return meaningful business decisions, such as:

- Target Achieved / Target Not Achieved
- Profit / Loss
- Eligible / Not Eligible
- Pass / Fail