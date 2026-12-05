# Week 3 — Basic and Logical Formulas
## Day 02: IF Function

---

# 1. Introduction to the IF Function

### Definition

The `IF()` function is a logical function in Excel that evaluates a condition and returns one result if the condition is TRUE and another result if the condition is FALSE.

In simple words, IF allows Excel to make decisions based on specified conditions.

### Why does the IF function exist?

In business, calculations alone are not always sufficient. Companies frequently need to make decisions based on numerical data.

For example:

- Did an employee achieve their sales target?
- Is a transaction profitable or loss-making?
- Is a student eligible for a scholarship?
- Should an employee receive a performance bonus?

Instead of checking every record manually, we can use IF to automate these decisions.

### Syntax

```excel
=IF(logical_test, value_if_true, value_if_false)
```

| Argument | Meaning |
|---|---|
| `logical_test` | The condition Excel needs to evaluate |
| `value_if_true` | The result returned when the condition is TRUE |
| `value_if_false` | The result returned when the condition is FALSE |

### Example

Suppose an employee generates ₹65,000 in sales against a target of ₹50,000.

```excel
=IF(65000>=50000,"Target Achieved","Target Not Achieved")
```

Result: `Target Achieved`

### How does it work?

1. Excel evaluates the logical condition.
2. If the condition is TRUE, Excel returns `value_if_true`.
3. If the condition is FALSE, Excel returns `value_if_false`.

The IF function does not independently decide what is good or bad. It follows the condition and outcomes specified by the user.

---

# 2. Understanding Text and Numerical Outputs

The IF function can return different types of results, depending on what the user specifies.

### A. Returning Text

When returning text, use double quotation marks.

```excel
=IF(A2>=50,"Pass","Fail")
```

- If marks are 50 or above → Pass.
- Otherwise → Fail.

Here, Pass and Fail are text strings.

### B. Returning Numbers

When returning numerical values, quotation marks are generally unnecessary.

```excel
=IF(A2>=50,100,0)
```

- If marks are 50 or above → 100.
- Otherwise → 0.

### C. Returning Calculated Values

IF can also perform calculations when a condition is satisfied.

```excel
=IF(A2>=50000,B2*10%,0)
```

If sales are at least ₹50,000, Excel calculates 10% of the value in B2. Otherwise, it returns zero.

### Important distinction

| Output type | Example | Quotation marks |
|---|---|---|
| Text | `"Pass"` | Required |
| Number | `100` | Not required |
| Percentage | `10%` | Not required |
| Calculation | `B2*10%` | Not required |

**Important:** A number enclosed in quotation marks, such as `"100"`, is text rather than a numerical value. Excel may convert some text values in certain operations, but it is better to use the correct data type.

---

# 3. IF Function in Business Decision-Making

### Example: Employee Sales Target

Suppose a company establishes a monthly sales target of ₹50,000.

| Employee | Monthly Sales | Sales Target |
|---|---:|---:|
| Rahul | 65,000 | 50,000 |
| Priya | 42,000 | 50,000 |
| Amit | 50,000 | 50,000 |
| Neha | 75,000 | 50,000 |
| Karan | 35,000 | 50,000 |

We want Excel to classify employees according to their performance.

Formula:

```excel
=IF(B2>=C2,"Target Achieved","Target Not Achieved")
```

| Employee | Monthly Sales | Performance Status |
|---|---:|---|
| Rahul | 65,000 | Target Achieved |
| Priya | 42,000 | Target Not Achieved |
| Amit | 50,000 | Target Achieved |
| Neha | 75,000 | Target Achieved |
| Karan | 35,000 | Target Not Achieved |

### Why does Amit receive Target Achieved?

Because the formula uses the `>=` operator.

It means greater than OR equal to.

Therefore, an employee achieving exactly ₹50,000 also qualifies.

### Business applications

The same approach can be used for:

- Sales performance evaluation
- Employee eligibility
- Student examination results
- Loan eligibility checks
- Inventory stock alerts
- Transaction approval conditions

---

# 4. Nested IF Function

### Definition

A Nested IF is an IF function placed inside another IF function.

It allows Excel to evaluate multiple conditions sequentially.

### Why does Nested IF exist?

A basic IF function handles two possible outcomes:

- TRUE
- FALSE

However, real-world business problems often have more than two possible outcomes.

For example, a business might want to classify its financial performance into:

- Profit
- Loss
- Break-even

A single basic IF cannot directly handle all three outcomes. Nested IF solves this problem.

### Syntax

```excel
=IF(condition1,result1,IF(condition2,result2,result3))
```

### Example: Profit, Loss and Break-even Classification

Suppose a business has the following transactions:

| Transaction | Revenue | Cost |
|---|---:|---:|
| T001 | 50,000 | 35,000 |
| T002 | 25,000 | 30,000 |
| T003 | 40,000 | 40,000 |
| T004 | 80,000 | 55,000 |
| T005 | 15,000 | 20,000 |
| T006 | 60,000 | 45,000 |

We want to classify every transaction.

Business rules:

- Revenue greater than Cost → Profit
- Revenue equal to Cost → Break-even
- Revenue less than Cost → Loss

### Formula

```excel
=IF(B3>C3,"Profit",IF(B3=C3,"Break-even","Loss"))
```

### Step-by-step evaluation

**First condition:**

```excel
B3>C3
```

Is Revenue greater than Cost?

- TRUE → Return Profit.
- FALSE → Evaluate the next IF.

**Second condition:**

```excel
B3=C3
```

Is Revenue equal to Cost?

- TRUE → Return Break-even.
- FALSE → Return Loss.

### Expected results

| Transaction | Revenue | Cost | Financial Status |
|---|---:|---:|---|
| T001 | 50,000 | 35,000 | Profit |
| T002 | 25,000 | 30,000 | Loss |
| T003 | 40,000 | 40,000 | Break-even |
| T004 | 80,000 | 55,000 | Profit |
| T005 | 15,000 | 20,000 | Loss |
| T006 | 60,000 | 45,000 | Profit |

### Why don't we explicitly check whether Revenue is less than Cost?

Consider the formula:

```excel
=IF(B3>C3,"Profit",IF(B3=C3,"Break-even","Loss"))
```

Excel evaluates two conditions:

1. Revenue is greater than Cost.
2. Revenue is equal to Cost.

If both conditions are FALSE, the remaining possibility is that Revenue is less than Cost.

Therefore, we can directly return `"Loss"`.

This is called a default outcome or ELSE logic.

**Assumption:** Both cells contain valid numerical values.

---

# 5. IFS Function

### Definition

The `IFS()` function evaluates multiple conditions in sequence and returns the result associated with the first condition that evaluates to TRUE.

It provides a simpler alternative to deeply nested IF formulas.

### Why does IFS exist?

When a business needs to evaluate several conditions, nested IF formulas can become difficult to read and maintain.

IFS allows us to write those conditions in a more straightforward structure.

### Syntax

```excel
=IFS(condition1,result1,condition2,result2,condition3,result3)
```

### Example: Profit, Loss and Break-even

Using the previous transaction dataset:

```excel
=IFS(B3>C3,"Profit",B3=C3,"Break-even",B3<C3,"Loss")
```

Excel evaluates the conditions from left to right.

- First condition TRUE → Profit.
- Otherwise, check the second condition.
- Second condition TRUE → Break-even.
- Otherwise, check the third condition.
- Third condition TRUE → Loss.

### Adding a default outcome

We can also use TRUE as the final condition.

```excel
=IFS(B3>C3,"Profit",B3=C3,"Break-even",TRUE,"Loss")
```

Here, the final TRUE acts as a default outcome if none of the earlier conditions is satisfied.

### Nested IF vs IFS

| Feature | Nested IF | IFS |
|---|---|---|
| Multiple conditions | Yes | Yes |
| Nested structure | Required | Not required |
| Readability | Can become difficult | Generally easier |
| Default outcome | Directly supplied in final ELSE argument | Can use TRUE as the final condition |
| Excel compatibility | Available in older Excel versions | Excel 2019 or later and Microsoft 365 |

**Important:** IFS is not available in every older version of Excel. Check your Excel version before using it in a workbook intended for others.

---

# 6. Sequential Condition Evaluation

### Definition

Sequential condition evaluation means Excel checks conditions in a specified order and stops when it finds the first TRUE condition.

This concept is particularly important when using Nested IF and IFS.

### Business example: Employee Commission Policy

Suppose a company establishes the following commission structure:

| Monthly Sales | Commission Rate |
|---|---:|
| Below ₹40,000 | 0% |
| ₹40,000–₹59,999 | 5% |
| ₹60,000–₹79,999 | 8% |
| ₹80,000 and above | 10% |

We need to calculate the commission rate based on monthly sales.

### Formula using Nested IF and AND

```excel
=IF(B2>=80000,10%,IF(AND(B2>=60000,B2<=79999),8%,IF(AND(B2>=40000,B2<=59999),5%,0%)))
```

This formula checks each sales range explicitly.

### Simplified formula using sequential evaluation

```excel
=IF(B2>=80000,10%,IF(B2>=60000,8%,IF(B2>=40000,5%,0%)))
```

### How does the simplified formula work?

Suppose monthly sales are ₹65,000.

1. Is sales greater than or equal to ₹80,000? FALSE.
2. Is sales greater than or equal to ₹60,000? TRUE.
3. Return 8%.

Why don't we need to check the upper boundary of ₹79,999?

Because the first condition has already eliminated every value of ₹80,000 or above.

Likewise, when Excel reaches the third condition, it already knows that sales are below ₹60,000.

### Why should the highest threshold be checked first?

Consider what happens if we check the lowest threshold first:

```excel
=IF(B2>=40000,5%,IF(B2>=60000,8%,IF(B2>=80000,10%,0%)))
```

If sales are ₹90,000, the first condition is already TRUE.

Excel returns 5% and stops evaluating the remaining conditions.

This produces the wrong commission rate.

Therefore, when using descending thresholds, evaluate the highest threshold first.

### Expected results

| Monthly Sales | Commission Rate |
|---:|---:|
| 30,000 | 0% |
| 40,000 | 5% |
| 59,999 | 5% |
| 60,000 | 8% |
| 79,999 | 8% |
| 80,000 | 10% |
| 95,000 | 10% |

---

# 7. IF with Financial Calculations

IF can return calculated financial values rather than just text labels.

This is especially useful in payroll, sales management, accounting and financial reporting.

### A. Conditional Commission Calculation

Suppose an employee receives a 10% commission if monthly sales reach ₹50,000.

Otherwise, no commission is paid.

```excel
=IF(B2>=50000,B2*10%,0)
```

Example:

- Monthly sales = ₹80,000
- Commission rate = 10%
- Commission = ₹8,000

If sales are ₹40,000, the commission is zero.

### B. Conditional Employee Bonus

Suppose a company offers a bonus equal to 10% of basic salary when an employee achieves the sales target.

Otherwise, the employee receives no bonus.

```excel
=IF(C2>=D2,B2*10%,0)
```

Where:

- B2 = Basic Salary
- C2 = Monthly Sales
- D2 = Sales Target

Example:

| Employee | Basic Salary | Monthly Sales | Target | Bonus |
|---|---:|---:|---:|---:|
| Rahul | 30,000 | 65,000 | 50,000 | 3,000 |
| Priya | 25,000 | 42,000 | 50,000 | 0 |
| Amit | 35,000 | 50,000 | 50,000 | 3,500 |
| Neha | 40,000 | 75,000 | 50,000 | 4,000 |

### C. Separating Decision and Calculation

A useful business spreadsheet design is to separate the performance decision from the financial calculation.

**Performance Status:**

```excel
=IF(C2>=D2,"Target Achieved","Target Not Achieved")
```

**Bonus Amount:**

```excel
=IF(C2>=D2,B2*10%,0)
```

Why is this useful?

- The first formula communicates the decision.
- The second formula calculates the financial impact.
- Both can be independently checked and audited.

This makes the workbook easier to understand and maintain.

---

# 8. Common Mistakes and Misunderstandings

| Mistake | Explanation | Correct approach |
|---|---|---|
| Forgetting quotation marks around text | Text results need double quotation marks | `"Pass"` |
| Putting quotation marks around numbers unnecessarily | Creates text rather than a numeric constant | `100` |
| Incorrect IF argument order | Excel may return the wrong result | Follow the correct syntax |
| Too many nested IF functions | Makes formulas difficult to understand | Consider IFS where appropriate |
| Incorrect condition sequence | An earlier condition may capture values meant for a later condition | Order thresholds carefully |
| Forgetting the default outcome | Some conditions may not be covered | Provide a suitable final outcome |
| Checking unnecessary conditions | Makes formulas longer without improving logic | Use sequential evaluation where appropriate |
| Assuming IFS automatically handles unmatched conditions | IFS returns an error if no condition is TRUE and no default is provided | Add a final `TRUE` condition when appropriate |

### Additional consideration: Missing or invalid data

The formulas in this lesson assume the referenced cells contain valid numerical values.

In real business datasets, cells may contain blanks, text, or errors.

A formula that works perfectly on clean sample data may not behave as intended on incomplete data.

Handling such cases is an important part of building reliable spreadsheets and will be developed further in later lessons.

---

# 9. Real-World Business Applications

| Business function | Application of IF |
|---|---|
| Accounting | Profit, Loss and Break-even classification |
| Sales | Employee target evaluation |
| Human Resources | Employee bonus eligibility |
| Payroll | Conditional incentive calculations |
| Marketing | Customer classification |
| Inventory | Low-stock alerts |
| Banking | Basic eligibility checks |
| Education | Pass and Fail classification |
| Financial Analysis | Conditional financial calculations |
| Retail | Discount and commission classification |

### Practical business perspective

Imagine a company with 5,000 employees.

Without logical formulas, someone might have to inspect employee sales individually and calculate bonuses manually.

With IF formulas, the company can automate the decision and bonus calculation across thousands of records.

This saves time, reduces repetitive work and improves consistency.

However, the business rules must be correctly defined. Excel will automate the rules you give it, even if those rules are incorrect.

---

# 10. Quick Revision

1. `IF()` evaluates a condition and returns one of two possible outcomes.
2. Text results generally require double quotation marks.
3. Numerical results do not require quotation marks.
4. Nested IF allows multiple conditions to be evaluated sequentially.
5. IFS provides a cleaner structure for evaluating multiple conditions.
6. The first TRUE condition determines the result in Nested IF and IFS.
7. A final ELSE outcome can eliminate unnecessary conditions.
8. Sequential evaluation allows some conditions and upper boundaries to be omitted safely.
9. Thresholds must be ordered carefully to avoid incorrect results.
10. IF can automate financial calculations such as bonuses and commissions.

---

# Day 02 — Final Learning Outcome

After completing this lesson, you should be able to:

- Construct basic IF formulas.
- Return text, numerical and calculated outputs.
- Build nested IF formulas.
- Use IFS for multiple-condition classification.
- Understand sequential condition evaluation.
- Design default outcomes using ELSE logic.
- Apply IF to commission, bonus and incentive calculations.
- Automate business decisions using logical formulas.

**Next Lesson: Day 03 — AND, OR and Combined Logical Functions**

We will study how Excel evaluates multiple conditions simultaneously and how businesses use combined logical tests for eligibility, approval, classification and decision-making.