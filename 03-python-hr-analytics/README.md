# Employee Attrition & HR Analytics (Python)

An automated Python exploratory data analysis (EDA) project examining **300 employee records** to identify attrition drivers across departments, overtime status, job satisfaction, and tenure.

## Project Workflow
1. Generates a reproducible 300-row dataset (`hr_data.csv`) with a fixed random seed.
2. Computes overall attrition rate and department-level attrition metrics using `pandas`.
3. Prints summary statistics to the terminal.
4. Exports **3 publication-ready charts** directly to the `charts/` directory.

## Key Outputs
- `hr_data.csv` — Employee dataset (`employee_id`, `department`, `tenure_years`, `monthly_salary`, `overtime`, `job_satisfaction`, `attrition`)
- `charts/attrition_by_department.png` — Bar chart comparing attrition rate across departments
- `charts/attrition_by_overtime.png` — Bar chart comparing attrition between overtime and non-overtime staff
- `charts/avg_salary_by_department.png` — Average monthly salary breakdown by department

## Visual Previews

### Attrition Rate by Department
![Attrition Rate by Department](./charts/attrition_by_department.png)

### Attrition Rate by Overtime Status
![Attrition Rate by Overtime Status](./charts/attrition_by_overtime.png)

### Average Monthly Salary by Department
![Average Monthly Salary by Department](./charts/avg_salary_by_department.png)

## Tech Stack
- Python 3
- `pandas`
- `matplotlib`

## How to Run
```bash
pip install pandas matplotlib
python hr_analysis.py
```
