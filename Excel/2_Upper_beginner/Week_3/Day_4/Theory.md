# WEEK 3 — DAY 04
# IFS FUNCTION AND ADVANCED CLASSIFICATION

## 1. Introduction to the IFS Function

### Simple Definition

The `IFS()` function evaluates multiple conditions and returns a corresponding result for the first condition that evaluates to TRUE.

In simple words, IFS allows us to check multiple conditions without writing several nested IF functions.

### Why Does It Exist?

Suppose a company wants to classify employee performance into five categories:

| Performance Score | Grade |
|---|---|
| 90 or above | A+ |
| 80 or above | A |
| 70 or above | B |
| 60 or above | C |
| Below 60 | D |

Using multiple nested IF functions can make the formula complicated and difficult to read.

The IFS function makes this classification easier to understand and maintain.

### Syntax

```excel
=IFS(logical_test1,value_if_true1,logical_test2,value_if_true2,...)
```

**Explanation:**

- `logical_test1`: First condition Excel evaluates.
- `value_if_true1`: Result returned if the first condition is TRUE.
- `logical_test2`: Second condition Excel evaluates if the first condition is FALSE.
- `value_if_true2`: Result returned if the second condition is TRUE.

This pattern continues until Excel finds a TRUE condition.

### How Does It Work?

IFS evaluates conditions sequentially, from left to right.

1. Excel evaluates the first condition.
2. If TRUE, it returns the corresponding result.
3. If FALSE, Excel moves to the next condition.
4. It continues until it finds a TRUE condition.
5. Once a TRUE condition is found, the corresponding result is returned and the remaining conditions are not evaluated.

**Important:** The order of conditions matters because IFS returns the result of the first TRUE condition.

---

## 2. Understanding Evaluation Order

Consider this business classification:

| Monthly Sales | Performance |
|---|---|
| ₹80,000 or above | Excellent |
| ₹60,000 or above | Very Good |
| ₹40,000 or above | Good |
| ₹20,000 or above | Average |
| Below ₹20,000 | Poor |

Correct formula:

```excel
=IFS(B2>=80000,"Excellent",B2>=60000,"Very Good",B2>=40000,"Good",B2>=20000,"Average",TRUE,"Poor")
```

### Why Do We Check ₹80,000 First?

Suppose an employee generates ₹95,000 in sales.

Excel checks:

| Condition | Result |
|---|---|
| B2 >= 80000 | TRUE |

Excel immediately returns "Excellent".

It does not need to evaluate the remaining conditions.

### What Happens If We Change the Order?

Consider this incorrect ordering:

```excel
=IFS(B2>=40000,"Good",B2>=60000,"Very Good",B2>=80000,"Excellent",TRUE,"Poor")
```

For ₹95,000:

- B2 >= 40000 → TRUE.
- Excel returns "Good".
- The remaining conditions are ignored.

Although the formula is syntactically valid, it produces an incorrect business classification.

### Key Principle

When using descending thresholds, check the highest threshold first and move towards the lowest.

---

## 3. Multiple-Condition Classification

IFS can classify data using several different thresholds.

### Practical Example: Employee Performance Grading

Suppose a company assigns employee grades based on performance scores.

| Performance Score | Grade |
|---|---|
| 90–100 | A+ |
| 80–89 | A |
| 70–79 | B |
| 60–69 | C |
| Below 60 | D |

Dataset:

| Employee | Performance Score |
|---|---:|
| Rahul | 95 |
| Priya | 84 |
| Amit | 73 |
| Neha | 65 |
| Karan | 48 |
| Sneha | 90 |
| Rohit | 80 |
| Pooja | 59 |

Formula:

```excel
=IFS(B2>=90,"A+",B2>=80,"A",B2>=70,"B",B2>=60,"C",TRUE,"D")
```

Expected results:

| Employee | Score | Grade |
|---|---:|---|
| Rahul | 95 | A+ |
| Priya | 84 | A |
| Amit | 73 | B |
| Neha | 65 | C |
| Karan | 48 | D |
| Sneha | 90 | A+ |
| Rohit | 80 | A |
| Pooja | 59 | D |

### Important Observation

The formula does not need to check both the lower and upper limits of every range.

For example, when checking:

```excel
B2>=90
```

then:

```excel
B2>=80
```

Excel only reaches the second condition if the first condition is FALSE.

Therefore, the descending order automatically creates the required classification ranges.

---

## 4. Nested IF versus IFS

Both functions can perform multiple-condition classification, but their structures differ.

### Nested IF

A nested IF places one IF function inside another IF function.

Example:

```excel
=IF(B2>=90,"A+",IF(B2>=80,"A",IF(B2>=70,"B",IF(B2>=60,"C","D"))))
```

### IFS

The same classification using IFS:

```excel
=IFS(B2>=90,"A+",B2>=80,"A",B2>=70,"B",B2>=60,"C",TRUE,"D")
```

### Comparison

| Basis | Nested IF | IFS |
|---|---|---|
| Structure | IF inside another IF | Multiple condition-result pairs |
| Readability | Can become difficult with many conditions | Generally easier to read |
| Complexity | More nested parentheses | Simpler structure |
| Multiple classifications | Supported | Supported |
| Default result | Usually provided through final ELSE argument | Can use TRUE as the final condition |
| Compatibility | Available in older Excel versions | Requires Excel 2019 or a compatible Microsoft 365 version |

### When Should We Use Them?

Use nested IF when working with older Excel versions or when the decision structure is naturally nested.

Use IFS when multiple conditions need to be evaluated sequentially and a clearer formula structure is preferred.

---

## 5. Default Outcomes and Unmatched Conditions

### What Is a Default Outcome?

A default outcome is the result Excel returns when none of the previous conditions is TRUE.

In IFS, we can use TRUE as the final logical condition.

Example:

```excel
=IFS(B2>=80,"High",B2>=50,"Medium",TRUE,"Low")
```

Here:

- Score >= 80 → High
- Score >= 50 → Medium
- All remaining scores → Low

### Why Use TRUE?

TRUE is always a TRUE logical value.

Therefore, if Excel reaches the final condition, it returns the default result.

Without a final TRUE condition, IFS returns `#N/A` if none of its supplied conditions is TRUE.

### Important Distinction

`TRUE` does not mean that all previous conditions are true.

It simply acts as a final fallback condition.

---

## 6. Combining IFS with AND and OR

Real business decisions frequently depend on more than one variable.

For example, an employee's performance may depend on:

- Monthly sales.
- Customer satisfaction.
- Number of successful transactions.

IFS can be combined with AND and OR to create more sophisticated classification models.

### A. Understanding AND

AND returns TRUE only when every specified condition is TRUE.

Syntax:

```excel
=AND(logical1,logical2,...)
```

Example:

```excel
=AND(B2>=100000,C2>=90%)
```

Both conditions must be satisfied:

- Sales >= ₹1,00,000.
- Satisfaction >= 90%.

If either condition is FALSE, AND returns FALSE.

### B. Understanding OR

OR returns TRUE when at least one specified condition is TRUE.

Syntax:

```excel
=OR(logical1,logical2,...)
```

Example:

```excel
=OR(B2>=100000,C2>=90%)
```

Only one condition needs to be satisfied.

### C. Combining IFS with AND

Business rule:

An employee receives Excellent classification when:

- Monthly sales >= ₹1,00,000.
- Customer satisfaction >= 90%.

Formula:

```excel
=IFS(AND(B2>=100000,C2>=90%),"Excellent",TRUE,"Other")
```

Both conditions must be TRUE.

### D. Combining IFS with OR

Business rule:

An employee receives Recognition when:

- Sales >= ₹1,00,000 OR
- Customer satisfaction >= 90%.

Formula:

```excel
=IFS(OR(B2>=100000,C2>=90%),"Recognised",TRUE,"Not Recognised")
```

Only one condition needs to be TRUE.

### E. Combining AND and OR Together

Consider this business rule:

An employee qualifies for Excellent performance when:

- Revenue >= ₹1,00,000 AND
- (Customer Satisfaction >= 90% OR Sales Growth >= 20%).

Formula:

```excel
=IFS(AND(B2>=100000,OR(C2>=90%,D2>=20%)),"Excellent",TRUE,"Other")
```

### Understanding the Logical Structure

The formula has two logical levels:

**Level 1 — AND**

Revenue must meet the minimum threshold.

**Level 2 — OR**

At least one of the remaining two conditions must be satisfied.

Example:

| Revenue | Satisfaction | Growth | Result |
|---:|---:|---:|---|
| ₹12,00,000 | 85% | 22% | Excellent |
| ₹12,00,000 | 95% | 10% | Excellent |
| ₹12,00,000 | 85% | 10% | Other |
| ₹8,00,000 | 95% | 22% | Other |

### Important Concept: Parentheses

Parentheses determine how Excel groups logical conditions.

Compare:

```excel
=AND(B2>=100000,OR(C2>=90%,D2>=20%))
```

with:

```excel
=OR(AND(B2>=100000,C2>=90%),D2>=20%)
```

These formulas represent different business rules.

In the first formula, revenue is mandatory.

In the second formula, sufficient sales growth alone can qualify an employee.

Always translate the business rule into logical groups before constructing the formula.

---

## 7. Business Applications of IFS

### A. Sales Performance Classification

Companies classify employees based on monthly sales.

Example:

- ₹1,00,000 or above → Excellent
- ₹75,000 or above → Very Good
- ₹50,000 or above → Good
- ₹25,000 or above → Average
- Otherwise → Poor

### B. Employee Performance Grading

HR departments use classification models to assign performance grades.

Example:

- 90 or above → A+
- 80 or above → A
- 70 or above → B
- 60 or above → C
- Otherwise → D

### C. Inventory Management

Retail businesses classify stock levels to identify inventory risks.

Example:

- 100 or above → High Stock
- 50 or above → Moderate Stock
- 20 or above → Low Stock
- Otherwise → Critical Stock

This helps management identify products that may require replenishment.

### D. Commission-Rate Classification

Companies assign different commission rates based on sales performance.

Example:

| Monthly Sales | Commission Rate |
|---|---:|
| ₹1,00,000 or above | 10% |
| ₹75,000 or above | 8% |
| ₹50,000 or above | 6% |
| ₹25,000 or above | 4% |
| Otherwise | 2% |

Formula:

```excel
=IFS(B2>=100000,10%,B2>=75000,8%,B2>=50000,6%,B2>=25000,4%,TRUE,2%)
```

**Important distinction:**

Commission rate and commission amount are different.

Commission Amount = Sales × Commission Rate

For example:

₹1,20,000 × 10% = ₹12,000.

IFS determines the rate. A separate multiplication calculates the actual commission amount.

---

## 8. Final Integrated Practical — Business Performance Classification Model

### Business Scenario

A retail company wants to evaluate its branches using three performance indicators:

1. Monthly Revenue
2. Customer Satisfaction
3. Monthly Sales Growth

Management has established the following classification rules:

| Performance | Business Conditions |
|---|---|
| Excellent | Revenue >= ₹10,00,000 AND Satisfaction >= 90% AND Growth >= 15% |
| Very Good | Revenue >= ₹7,50,000 AND Satisfaction >= 85% |
| Good | Revenue >= ₹5,00,000 AND Growth >= 5% |
| Average | Revenue >= ₹2,50,000 |
| Poor | Otherwise |

### Dataset

| Branch | Monthly Revenue | Satisfaction | Sales Growth |
|---|---:|---:|---:|
| Dhanbad | ₹12,00,000 | 95% | 18% |
| Ranchi | ₹9,00,000 | 88% | 12% |
| Bokaro | ₹11,00,000 | 82% | 20% |
| Patna | ₹6,00,000 | 92% | 8% |
| Jamshedpur | ₹4,00,000 | 80% | 3% |
| Kolkata | ₹8,00,000 | 90% | 16% |
| Delhi | ₹3,00,000 | 75% | 6% |
| Mumbai | ₹1,50,000 | 70% | -2% |
| Chennai | ₹7,00,000 | 86% | 7% |
| Pune | ₹10,50,000 | 92% | 14% |

### Formula

```excel
=IFS(AND(B2>=1000000,C2>=90%,D2>=15%),"Excellent",AND(B2>=750000,C2>=85%),"Very Good",AND(B2>=500000,D2>=5%),"Good",B2>=250000,"Average",TRUE,"Poor")
```

### Expected Classification

| Branch | Performance |
|---|---|
| Dhanbad | Excellent |
| Ranchi | Very Good |
| Bokaro | Good |
| Patna | Good |
| Jamshedpur | Average |
| Kolkata | Very Good |
| Delhi | Average |
| Mumbai | Poor |
| Chennai | Good |
| Pune | Very Good |

### Business Interpretation

- Dhanbad is the only branch satisfying all three Excellent conditions.
- Bokaro has high revenue and strong sales growth but fails the Excellent satisfaction requirement.
- Pune has high revenue and customer satisfaction but fails the Excellent sales-growth requirement.
- Mumbai falls under Poor because it fails all preceding classification conditions.

This practical demonstrates how Excel can convert raw business data into meaningful performance categories.

---

## 9. Common Mistakes and Misunderstandings

### Mistake 1: Incorrect Condition Ordering

Putting lower thresholds before higher thresholds can cause incorrect classifications.

**Solution:** For descending thresholds, evaluate the highest threshold first.

### Mistake 2: Forgetting the Default Condition

Without a final TRUE condition, IFS may return `#N/A` when no condition matches.

**Solution:** Add a suitable fallback condition.

### Mistake 3: Confusing AND and OR

- AND requires every condition to be TRUE.
- OR requires at least one condition to be TRUE.

**Solution:** Carefully identify whether the business rule uses "AND" or "OR".

### Mistake 4: Incorrect Parentheses

Incorrect grouping can change the meaning of a logical formula.

**Solution:** Break complex conditions into smaller logical groups before writing the formula.

### Mistake 5: Confusing a Valid Formula with Correct Business Logic

Excel can accept a formula even when its classification logic is incorrect.

**Solution:** Test the formula with boundary values and different combinations of inputs.

### Mistake 6: Misinterpreting Results

Correct calculations do not automatically guarantee correct business conclusions.

**Solution:** Verify both the formula output and the interpretation of the output.

---

## 10. Quick Revision

| Function / Concept | Purpose |
|---|---|
| IFS | Evaluates multiple conditions sequentially |
| AND | TRUE only when all conditions are TRUE |
| OR | TRUE when at least one condition is TRUE |
| TRUE as final condition | Provides a default outcome |
| Nested IF | Places one IF inside another |
| IFS + AND | Classifies using multiple mandatory conditions |
| IFS + OR | Classifies when at least one condition is sufficient |
| IFS + AND + OR | Handles more complex business rules |

### Remember These Five Principles

1. IFS evaluates conditions from left to right.
2. The first TRUE condition determines the result.
3. Condition ordering is important.
4. AND means all conditions must be TRUE; OR means at least one must be TRUE.
5. Always test classification boundaries and interpret results carefully.

---

## 11. Final Learning Outcome

After completing Day 04, you should be able to:

- Understand and apply the IFS function.
- Construct multiple-condition classification formulas.
- Differentiate between nested IF and IFS.
- Handle unmatched conditions using TRUE.
- Combine IFS with AND and OR.
- Build business classification models.
- Interpret classification results accurately.
- Identify formula errors and logical mistakes.

**Day 04 Complete — IFS Function and Advanced Classification.**