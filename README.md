# SQL Project Assignment – Project & Task Management

This project is part of a SQL assignment to simulate real-world project and task tracking for a company.

---

## 📂 Tables Used

- **Projects**: Project details
- **Tasks**: Task details assigned to members
- **Teams**: Team member details
- **Model_Training**: AI model details and performance
- **Data_Sets**: Datasets used in projects

---

## 🧠 SQL Concepts Demonstrated

- CTE (Common Table Expressions)
- Subqueries
- Window functions (RANK, ROW_NUMBER)
- Aggregation
- Filtering with JOIN, NOT IN, and DATE functions

---

## 📝 Queries Included

1. Total and completed tasks per project (CTE)
2. Top 2 team members by task count (RANK)
3. Tasks with due_date earlier than project average (correlated subquery)
4. Project(s) with max budget
5. Completion percentage per project
6. Task count per assigned person (window function)
7. Incomplete tasks for team leads due in 15 days
8. Projects without tasks assigned
9. Best model per project by accuracy (ROW_NUMBER)
10. Projects with datasets >10GB updated within 30 days
