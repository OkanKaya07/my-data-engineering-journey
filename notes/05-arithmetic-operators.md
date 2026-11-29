# Arithmetic operators: calculating a value for each row

I started with `SELECT 11 / 2` before using a salary column. That made it easier to separate the calculation from the table and its missing values. My saved [MotherDuck cells](../sql/original/arithmetic-operators.sql) include these experiments; the [executed notebook](../notebooks/05-arithmetic-operators.ipynb) repeats the parts that can run offline.

| Expression in DuckDB | Result | What I use it for |
| --- | --- | --- |
| `11 + 2`, `11 - 2` | 13, 9 | Add or subtract a fixed amount |
| `11 * 2`, `11 / 2` | 22, 5.5 | Scale a value or divide it |
| `11 // 2` | 5 | Integer division with integer inputs |
| `11 ^ 2` | 121 | Power in DuckDB; this symbol is not portable across SQL engines |
| `11 % 2` | 1 | Remainder, rather than a percentage |
| `(222 + 78) / 2` | 150 | Calculate the midpoint after addition |

`%` means something different inside a `LIKE` pattern: there it matches text. Parentheses also matter: `salary_year_avg / (52 * 40)` divides by 2,080, while `salary_year_avg / 52 * 40` does a different calculation.

## Using my salary queries carefully

My first hourly examples subtract and add 5. The next ones multiply by 0.80 and 1.20. These are **invented scenario bands**, not the original advertised minimum and maximum and not confidence intervals. An average alone cannot recover the original range.

The annual-to-hourly example assumes 52 weeks and 40 hours per week. It is an equivalent under that assumption, not an observed hourly wage. Keeping `OR` between the two `IS NOT NULL` checks retains rows with either kind of salary. Replacing it with `AND` requires both values in the same row and can exclude the rows I meant to inspect.

The small bundled extract does not contain `salary_hour_avg`. I keep the real original queries for MotherDuck and use an explicitly **synthetic three-row fixture** in the offline notebook for the hourly calculations. The annual examples use the real extract. Missing values are not filled with invented salaries.

![Division and integer division executed in MotherDuck](../assets/screenshots/motherduck-arithmetic.png)

## One filter I wanted to understand

`salary_year_avg % 1000 = 0` keeps recorded values divisible by 1,000. It is a numeric check, not a general check for how a salary was formatted in the original advert. See the [practice SQL](../sql/practice/04-arithmetic.sql).

Source: original notes based on Luke Barousse's [course transcript](https://www.youtube.com/watch?v=ol9_NnC9-cc), arithmetic lesson, plus my saved MotherDuck notebook **1.5 Arithmetic Operators**. SQL behavior is checked by execution in DuckDB.
