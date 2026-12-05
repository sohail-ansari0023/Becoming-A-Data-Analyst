# Week 3 — Basic and Logical Formulas
## Day 03: AND, OR and Combined Logical Functions

---

# 1. Introduction to Logical Functions

### Definition

Logical functions in Excel evaluate conditions and return logical results such as `TRUE` or `FALSE`.

They help Excel evaluate business rules involving one or multiple conditions.

The two important logical functions covered in this lesson are:

- `AND()`
- `OR()`

These functions are frequently combined with `IF()` to automate business decisions.

### Why do logical functions exist?

In real-world business situations, decisions rarely depend on just one condition.

For example, a company might offer an employee bonus only if:

- Monthly sales reach ₹50,000.
- Attendance is at least 90%.

Similarly, a bank might evaluate an application using multiple eligibility requirements.

Logical functions allow Excel to evaluate these conditions automatically instead of requiring manual inspection.

---

# 2. AND Function

### Definition

The `AND()` function evaluates multiple logical conditions and returns TRUE only when all conditions are TRUE.

If even one condition is FALSE, the final result is FALSE.

### Syntax

```excel
=AND(logical1, [logical2], ...)
```

| Argument | Meaning |
|---|---|
| `logical1` | First condition to evaluate |
| `logical2` | Second condition to evaluate |
| `...` | Additional conditions, if required |

### Why does AND exist?

Businesses frequently establish policies requiring multiple requirements to be satisfied simultaneously.

For example, an employee might qualify for a bonus only when both sales and attendance requirements are achieved.

Checking only one condition would produce an incomplete decision.

### Step-by-step example

Suppose an employee has:

- Monthly sales = ₹65,000
- Required sales = ₹50,000
- Attendance = 95%
- Required attendance = 90%

Formula:

```excel
=AND(B2>=50000,C2>=90%)
```

Excel evaluates two conditions:

**Condition 1:**

```excel
B2>=50000
```

Sales ≥ ₹50,000 → TRUE.

**Condition 2:**

```excel
C2>=90%
```

Attendance ≥ 90% → TRUE.

Final result: TRUE.

Now suppose attendance is only 85%.

- Sales condition → TRUE.
- Attendance condition → FALSE.

Final result: FALSE.

### AND Truth Table

A truth table demonstrates how logical results change according to different combinations of conditions.

| Condition 1 | Condition 2 | AND Result |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | FALSE |
| FALSE | TRUE | FALSE |
| FALSE | FALSE | FALSE |

**Important principle:**

AND = All conditions must be TRUE.

### Business application: Employee Bonus Eligibility

Suppose a company establishes the following policy:

An employee qualifies for a bonus only if:

1. Monthly Sales ≥ ₹50,000.
2. Attendance ≥ 90%.

Dataset:

| Employee | Monthly Sales | Attendance |
|---|---:|---:|
| Rahul | 65,000 | 95% |
| Priya | 45,000 | 98% |
| Amit | 55,000 | 85% |
| Neha | 75,000 | 92% |
| Karan | 35,000 | 88% |
| Sneha | 60,000 | 90% |
| Rohit | 80,000 | 75% |
| Pooja | 50,000 | 96% |

Formula:

```excel
=AND(B2>=50000,C2>=90%)
```

Expected results:

| Employee | Bonus Eligibility |
|---|---|
| Rahul | TRUE |
| Priya | FALSE |
| Amit | FALSE |
| Neha | TRUE |
| Karan | FALSE |
| Sneha | TRUE |
| Rohit | FALSE |
| Pooja | TRUE |

### Understanding the results

- Priya fails the sales requirement despite excellent attendance.
- Amit achieves the sales requirement but fails attendance.
- Sneha satisfies both requirements exactly at the applicable thresholds.
- Pooja also satisfies both requirements.

This demonstrates why AND is useful when a business policy requires every condition to be satisfied.

---

# 3. OR Function

### Definition

The `OR()` function evaluates multiple logical conditions and returns TRUE if at least one condition is TRUE.

It returns FALSE only when all conditions are FALSE.

### Syntax

```excel
=OR(logical1, [logical2], ...)
```

### Why does OR exist?

Some business policies allow multiple alternative ways to qualify.

For example, a company might offer a special incentive if an employee:

- Achieves monthly sales of ₹1,00,000.

OR

- Acquires at least 10 new customers.

The employee does not need to satisfy both requirements. Either one is sufficient.

### Step-by-step example

Suppose an employee has:

- Monthly sales = ₹80,000.
- New customers = 12.

Formula:

```excel
=OR(B2>=100000,C2>=10)
```

Excel evaluates:

| Condition | Result |
|---|---|
| Sales ≥ ₹1,00,000 | FALSE |
| New Customers ≥ 10 | TRUE |

Final result: TRUE.

The employee qualifies through the new-customer condition.

### OR Truth Table

| Condition 1 | Condition 2 | OR Result |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | TRUE |
| FALSE | TRUE | TRUE |
| FALSE | FALSE | FALSE |

**Important principle:**

OR = At least one condition must be TRUE.

### Business application: Employee Incentive Eligibility

Suppose a company offers an incentive if an employee satisfies either of these conditions:

- Monthly Sales ≥ ₹1,00,000.
- New Customers ≥ 10.

Dataset:

| Employee | Monthly Sales | New Customers |
|---|---:|---:|
| Rahul | 1,20,000 | 5 |
| Priya | 80,000 | 12 |
| Amit | 90,000 | 8 |
| Neha | 1,10,000 | 15 |
| Karan | 50,000 | 3 |

Formula:

```excel
=OR(B2>=100000,C2>=10)
```

Expected results:

| Employee | Incentive Eligibility |
|---|---|
| Rahul | TRUE |
| Priya | TRUE |
| Amit | FALSE |
| Neha | TRUE |
| Karan | FALSE |

### Understanding the results

- Rahul qualifies through monthly sales.
- Priya qualifies through new customers.
- Amit satisfies neither condition.
- Neha satisfies both conditions.
- Karan satisfies neither condition.

This demonstrates how OR allows alternative eligibility routes.

---

# 4. Difference Between AND and OR

Both functions evaluate multiple conditions, but their decision-making logic is different.

| Feature | AND | OR |
|---|---|---|
| Main purpose | All conditions must be satisfied | At least one condition must be satisfied |
| Returns TRUE when | Every condition is TRUE | One or more conditions are TRUE |
| Returns FALSE when | At least one condition is FALSE | Every condition is FALSE |
| Business application | Mandatory eligibility requirements | Alternative eligibility requirements |

### Practical comparison

Suppose an employee has:

- Sales condition = TRUE.
- Attendance condition = FALSE.

Using AND:

```excel
=AND(TRUE,FALSE)
```

Result: FALSE.

Using OR:

```excel
=OR(TRUE,FALSE)
```

Result: TRUE.

The same inputs produce different results because the functions follow different logical rules.

---

# 5. Combining IF with AND

### Definition

Combining `IF()` with `AND()` allows Excel to evaluate multiple mandatory conditions and return a meaningful business decision.

AND evaluates the conditions, while IF determines what result should be returned.

### Why does this combination exist?

AND alone returns only TRUE or FALSE.

However, businesses usually require meaningful outputs such as:

- Bonus Eligible
- Not Eligible
- Approved
- Rejected

Combining IF and AND converts logical results into practical business decisions.

### Syntax

```excel
=IF(AND(condition1,condition2),value_if_true,value_if_false)
```

### Example: Employee Bonus Eligibility

Business policy:

An employee qualifies for a bonus only if:

1. Monthly Sales ≥ ₹50,000.
2. Attendance ≥ 90%.

Formula:

```excel
=IF(AND(B2>=50000,C2>=90%),"Bonus Eligible","Not Eligible")
```

### Step-by-step evaluation

Suppose an employee has:

- Sales = ₹65,000.
- Attendance = 95%.

**Step 1:** AND checks both conditions.

- Sales ≥ ₹50,000 → TRUE.
- Attendance ≥ 90% → TRUE.

**Step 2:** AND returns TRUE.

**Step 3:** IF evaluates the result.

Since the logical result is TRUE, Excel returns:

`Bonus Eligible`

If either condition fails, Excel returns:

`Not Eligible`

### Expected business output

| Employee | Sales | Attendance | Final Decision |
|---|---:|---:|---|
| Rahul | 65,000 | 95% | Bonus Eligible |
| Priya | 45,000 | 98% | Not Eligible |
| Amit | 55,000 | 85% | Not Eligible |
| Neha | 75,000 | 92% | Bonus Eligible |

---

# 6. Combining IF with OR

### Definition

Combining `IF()` with `OR()` allows Excel to return a meaningful result when at least one of several alternative conditions is satisfied.

### Syntax

```excel
=IF(OR(condition1,condition2),value_if_true,value_if_false)
```

### Example: Special Employee Incentive

Business policy:

An employee qualifies for a special incentive if:

- Monthly Sales ≥ ₹1,00,000.

OR

- New Customers ≥ 10.

Formula:

```excel
=IF(OR(B2>=100000,C2>=10),"Incentive Approved","Not Approved")
```

### Step-by-step evaluation

Suppose an employee has:

- Sales = ₹80,000.
- New Customers = 12.

Excel evaluates:

1. Sales ≥ ₹1,00,000 → FALSE.
2. New Customers ≥ 10 → TRUE.
3. OR returns TRUE.
4. IF returns Incentive Approved.

### Expected results

| Employee | Sales | New Customers | Decision |
|---|---:|---:|---|
| Rahul | 1,20,000 | 5 | Incentive Approved |
| Priya | 80,000 | 12 | Incentive Approved |
| Amit | 90,000 | 8 | Not Approved |
| Neha | 1,10,000 | 15 | Incentive Approved |
| Karan | 50,000 | 3 | Not Approved |

---

# 7. Combining AND and OR Together

### Definition

AND and OR can be nested inside one another to evaluate complex business rules involving mandatory and alternative conditions.

### Why does this exist?

Real-world business policies often combine:

- Conditions that must always be satisfied.
- Alternative conditions where satisfying just one is sufficient.

Using AND and OR together allows Excel to represent these policies accurately.

### Example: Employee Recognition Programme

Suppose a company introduces a recognition programme.

An employee qualifies if:

**Mandatory condition:**

- Monthly Sales ≥ ₹80,000.

AND

**At least one additional condition:**

- Attendance ≥ 95%.
- New Customers ≥ 10.

The logical structure is:

```text
Sales requirement
AND
(
    Attendance requirement
    OR
    New Customer requirement
)
```

### Formula

```excel
=IF(AND(B2>=80000,OR(C2>=95%,D2>=10)),"Eligible","Not Eligible")
```

Where:

- B2 = Monthly Sales.
- C2 = Attendance.
- D2 = New Customers.

### Step-by-step evaluation

Suppose an employee has:

- Sales = ₹90,000.
- Attendance = 92%.
- New Customers = 12.

**Step 1: Evaluate OR**

- Attendance ≥ 95% → FALSE.
- New Customers ≥ 10 → TRUE.

OR returns TRUE.

**Step 2: Evaluate AND**

- Sales ≥ ₹80,000 → TRUE.
- OR result → TRUE.

AND returns TRUE.

**Step 3: Evaluate IF**

Since the complete logical result is TRUE, Excel returns:

`Eligible`

### Expected results

| Employee | Monthly Sales | Attendance | New Customers | Recognition Status |
|---|---:|---:|---:|---|
| Rahul | 90,000 | 92% | 12 | Eligible |
| Priya | 85,000 | 96% | 5 | Eligible |
| Amit | 75,000 | 98% | 15 | Not Eligible |
| Neha | 1,00,000 | 94% | 8 | Not Eligible |
| Karan | 80,000 | 95% | 4 | Eligible |
| Sneha | 65,000 | 99% | 20 | Not Eligible |
| Rohit | 1,20,000 | 88% | 3 | Not Eligible |
| Pooja | 82,000 | 91% | 11 | Eligible |

---

# 8. Understanding Logical Grouping and Parentheses

### Definition

Logical grouping means organizing conditions using parentheses so Excel evaluates the intended combination of conditions.

Parentheses are especially important when combining AND and OR.

### Why does logical grouping matter?

A formula can be syntactically correct but represent the wrong business policy.

Consider the original recognition policy:

- Sales ≥ ₹80,000.
- AND either attendance ≥ 95% OR new customers ≥ 10.

Correct formula:

```excel
=IF(AND(B2>=80000,OR(C2>=95%,D2>=10)),"Eligible","Not Eligible")
```

Now consider this alternative:

```excel
=IF(OR(AND(B2>=80000,C2>=95%),D2>=10),"Eligible","Not Eligible")
```

These formulas represent different business rules.

### Correct interpretation of Formula 1

```excel
AND(
    Sales >= 80000,
    OR(Attendance >= 95%, New Customers >= 10)
)
```

Meaning:

Sales must reach ₹80,000 AND at least one additional condition must be satisfied.

### Interpretation of Formula 2

```excel
OR(
    AND(Sales >= 80000, Attendance >= 95%),
    New Customers >= 10
)
```

Meaning:

Either:

- Sales reach ₹80,000 AND attendance reaches 95%.

OR

- New customers reach 10.

Under this second policy, an employee with only ₹50,000 in sales could qualify by acquiring 10 new customers.

That violates the original mandatory sales requirement.

### Important lesson

The placement of parentheses can change the meaning of a business rule.

Always translate the business policy into logical steps before writing the formula.

---

# 9. Common Mistakes and Misunderstandings

| Mistake | Explanation | Correct approach |
|---|---|---|
| Confusing AND with OR | They follow different logical rules | Understand their truth tables |
| Using AND when alternatives are allowed | Every condition would become mandatory | Use OR |
| Using OR when all requirements are mandatory | Employees may qualify without meeting every requirement | Use AND |
| Incorrect parentheses | Changes the intended logical grouping | Organize conditions carefully |
| Forgetting the IF function | AND and OR alone return logical values | Combine with IF when meaningful labels are required |
| Incorrect cell references | Excel evaluates the wrong data | Verify column and cell references |
| Using incorrect thresholds | Business classifications become inaccurate | Verify policy boundaries |
| Assuming a valid formula means correct business logic | Syntax can be correct while the decision rule is wrong | Test with different example records |

---

# 10. Practical Applications in Business and Data Analysis

| Business area | Application | Logical approach |
|---|---|---|
| Human Resources | Employee bonus eligibility | AND |
| Sales Management | Incentive eligibility through alternative targets | OR |
| Banking | Basic loan eligibility checks | AND / OR |
| Retail | Customer discount qualification | AND + OR |
| Inventory | Reorder alerts based on multiple conditions | AND / OR |
| Accounting | Transaction approval | AND |
| Marketing | Customer segmentation | AND / OR |
| Education | Scholarship eligibility | AND + OR |
| Customer Management | Loyalty programme qualification | AND + OR |

### Real-world data analysis perspective

Imagine a retail company has 50,000 customers.

The company wants to identify customers eligible for a special discount.

Its policy states:

- Total purchase value must be at least ₹10,000.

AND

- The customer must either be a Premium Member OR have made at least 5 purchases.

Formula:

```excel
=IF(AND(B2>=10000,OR(C2="Premium Member",D2>=5)),"Discount Approved","Discount Not Approved")
```

This formula can be copied across all 50,000 customer records.

Instead of manually inspecting each customer, Excel automates the eligibility decision.

This is a simple example of rule-based classification in business data analysis.

---

# 11. Quick Revision

1. `AND()` evaluates multiple conditions and returns TRUE only when all conditions are TRUE.
2. `OR()` returns TRUE when at least one condition is TRUE.
3. AND returns FALSE if even one condition is FALSE.
4. OR returns FALSE only when all conditions are FALSE.
5. `IF()` converts logical results into meaningful business decisions.
6. IF + AND is useful when every requirement must be satisfied.
7. IF + OR is useful when alternative qualification routes exist.
8. AND and OR can be combined to represent complex business rules.
9. Parentheses control the grouping of logical conditions.
10. A formula can be technically valid but logically incorrect if the business rules are represented incorrectly.

---

# Day 03 — Final Learning Outcome

After completing this lesson, you should be able to:

- Understand the purpose and working of AND and OR.
- Interpret AND and OR truth tables.
- Evaluate multiple conditions simultaneously.
- Combine IF with AND.
- Combine IF with OR.
- Nest AND and OR inside one another.
- Understand logical grouping using parentheses.
- Translate business policies into Excel formulas.
- Build automated eligibility and classification systems.

**Next Lesson: Day 04 — IFS and Advanced Classification**

We will learn how to build structured classification systems using multiple conditions, including:

- Employee performance grades.
- Customer segmentation.
- Business risk categories.
- Sales performance classifications.
- Multi-level business decision systems.