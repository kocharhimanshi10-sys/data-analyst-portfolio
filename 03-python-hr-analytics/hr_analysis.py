import random
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

random.seed(42)
out_dir = Path(__file__).parent
charts_dir = out_dir / "charts"
charts_dir.mkdir(exist_ok=True)

departments = ["Engineering", "Sales", "HR", "Marketing", "Operations"]
rows = []
for i in range(1, 301):
    dept = random.choice(departments)
    tenure = random.randint(0, 10)
    salary = random.randint(35000, 120000)
    overtime = random.choices(["Yes", "No"], weights=[0.32, 0.68])[0]
    satisfaction = random.randint(1, 5)
    attr_prob = 0.08
    if overtime == "Yes":
        attr_prob += 0.22
    if satisfaction <= 2:
        attr_prob += 0.20
    if tenure <= 2:
        attr_prob += 0.10
    attrition = "Yes" if random.random() < attr_prob else "No"
    rows.append({
        "employee_id": f"EMP-{1000+i}",
        "department": dept,
        "tenure_years": tenure,
        "monthly_salary": salary,
        "overtime": overtime,
        "job_satisfaction": satisfaction,
        "attrition": attrition
    })

df = pd.DataFrame(rows)
df.to_csv(out_dir / "hr_data.csv", index=False)

df["left"] = (df["attrition"] == "Yes").astype(int)
overall_rate = df["left"].mean() * 100
print(f"Total Employees: {len(df)}")
print(f"Overall Attrition Rate: {overall_rate:.1f}%")
print("\nAttrition Rate by Department:")
dept_attr = df.groupby("department")["left"].mean().sort_values(ascending=False) * 100
print(dept_attr.round(1))

plt.figure(figsize=(8, 4.5))
dept_attr.plot(kind="bar", color="#1F3A52")
plt.title("Attrition Rate by Department (%)")
plt.ylabel("Attrition Rate (%)")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig(charts_dir / "attrition_by_department.png", dpi=150)
plt.close()

ot_attr = df.groupby("overtime")["left"].mean() * 100
plt.figure(figsize=(6, 4.5))
ot_attr.plot(kind="bar", color=["#2E6F73", "#D97706"])
plt.title("Attrition Rate by Overtime Status (%)")
plt.ylabel("Attrition Rate (%)")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig(charts_dir / "attrition_by_overtime.png", dpi=150)
plt.close()

avg_sal = df.groupby("department")["monthly_salary"].mean().sort_values(ascending=False)
plt.figure(figsize=(8, 4.5))
avg_sal.plot(kind="bar", color="#2E6F73")
plt.title("Average Monthly Salary by Department")
plt.ylabel("Average Salary")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig(charts_dir / "avg_salary_by_department.png", dpi=150)
plt.close()

print("\nSaved hr_data.csv and 3 charts in ./charts/")
