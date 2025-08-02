
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    budget DECIMAL(12,2)
);

INSERT INTO Projects (project_id, project_name, start_date, end_date, budget) VALUES
(1, 'Data Migration', '2024-01-01', '2024-06-30', 50000.00),
(2, 'AI Chatbot', '2024-02-15', '2024-08-15', 70000.00),
(3, 'Vision System', '2024-03-01', '2024-09-30', 60000.00),
(4, 'Website Redesign', '2024-04-01', '2024-10-01', 30000.00),
(5, 'Speech Recognition', '2024-05-01', '2024-11-30', 45000.00);


CREATE TABLE Tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(100),
    assigned_to INT,
    due_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

INSERT INTO Tasks (task_id, project_id, task_name, assigned_to, due_date, status) VALUES
(11, 1, 'Setup project repository with version control', 1, '2025-03-25', 'Completed'),
(12, 1, 'Define project requirements and milestones', 2, '2025-04-15', 'Pending'),
(13, 2, 'Database schema design', 1, '2025-06-10', 'Completed'),
(14, 2, 'Backend API development - Phase 1', 3, '2025-08-01', 'Pending'),
(15, 3, 'Modeling and Data Preprocessing', 4, '2025-04-22', 'Completed'),
(16, 3, 'Hyperparameter tuning of ML models', 2, '2025-06-17', 'Pending'),
(17, 4, 'Testing and integration', 2, '2025-07-25', 'Completed'),
(18, 4, 'Deployment to staging server', 3, '2025-05-19', 'Pending'),
(19, 5, 'Create data pipeline for ETL', 5, '2025-08-15', 'Pending'),
(20, 5, 'Prepare final project documentation', 5, '2025-09-11', 'Pending');


CREATE TABLE Teams (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100),
    role VARCHAR(50),
    email VARCHAR(100),
    team_id INT
);

INSERT INTO Teams (member_id, member_name, role, team_id) VALUES
(1, 'Ameen', 'Developer', 101),
(2, 'Nafid', 'Team Lead', 102),
(3, 'Joel', 'Developer', 102),
(4, 'Muhammed', 'Tester', 101),
(5, 'Rinas', 'Team Lead', 103);

CREATE TABLE Model_Training (
    training_id INT PRIMARY KEY,
    project_id INT,
    model_name VARCHAR(100),
    accuracy DECIMAL(5,2),
    training_date DATE,
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

INSERT INTO Model_Training (training_id, project_id, model_name, accuracy, training_date) VALUES
(1, 1, 'ModelA', 89.50, '2024-05-01'),
(2, 1, 'ModelB', 92.30, '2024-05-15'),
(3, 2, 'ModelC', 85.00, '2024-07-01'),
(4, 3, 'GPT', 90.00, '2024-08-15'),
(5, 3, 'Chatbot', 88.40, '2024-08-01');

CREATE TABLE Data_Sets (
    dataset_id INT PRIMARY KEY,
    project_id INT,
    dataset_name VARCHAR(100),
    size_gb DECIMAL(5,2),
    last_updated DATE,
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

INSERT INTO Data_Sets (dataset_id, project_id, dataset_name, size_gb, last_updated) VALUES
(1, 1, 'Chat Logs', 12.5, '2024-07-05'),
(2, 2, 'Sales Data', 9.8, '2024-06-25'),
(3, 3, 'Image Set', 15.0, '2024-07-15'),
(4, 4, 'Inventory', 5.6, '2024-06-01'),
(5, 5, 'Audio Clips', 13.0, '2024-07-20');

WITH TaskStats AS (
    SELECT 
        project_id,
        COUNT(*) AS total_tasks,
        SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) AS completed_tasks
    FROM Tasks
    GROUP BY project_id
)
SELECT 
    p.project_name,
    ts.total_tasks,
    ts.completed_tasks
FROM TaskStats ts
JOIN Projects p ON p.project_id = ts.project_id;

SELECT *
FROM (
    SELECT 
        t.assigned_to,
        tm.member_name,
        COUNT(*) AS task_count,
        RANK() OVER (ORDER BY COUNT(*) DESC) AS rk
    FROM Tasks t
    JOIN Teams tm ON t.assigned_to = tm.member_id
    GROUP BY t.assigned_to, tm.member_name
) ranked
WHERE rk <= 2;

SELECT *
FROM Tasks t
WHERE due_date < (
    SELECT AVG(due_date)
    FROM Tasks
    WHERE project_id = t.project_id
);

SELECT 
    p.project_name,
    COUNT(t.task_id) AS total_tasks,
    SUM(CASE WHEN t.status = 'Completed' THEN 1 ELSE 0 END) AS completed_tasks,
    ROUND(
        (SUM(CASE WHEN t.status = 'Completed' THEN 1 ELSE 0 END) * 100.0) / COUNT(t.task_id), 
        2
    ) AS completion_percentage
FROM Projects p
LEFT JOIN Tasks t ON p.project_id = t.project_id
GROUP BY p.project_name;

SELECT 
    task_name,
    assigned_to,
    COUNT(*) OVER (PARTITION BY assigned_to) AS tasks_assigned_to_member
FROM Tasks
ORDER BY assigned_to;

SELECT *
FROM Tasks t
JOIN Teams tm ON t.assigned_to = tm.member_id
WHERE tm.role = 'Team Lead'
  AND t.status != 'Completed'
  AND t.due_date <= CURRENT_DATE + INTERVAL 15 DAY;


SELECT *
FROM Projects
WHERE project_id NOT IN (
    SELECT DISTINCT project_id FROM Tasks
);

SELECT project_id, model_name, accuracy
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY project_id ORDER BY accuracy DESC) AS rn
    FROM Model_Training
) ranked
WHERE rn = 1;

SELECT DISTINCT p.project_name
FROM Projects p
JOIN Data_Sets ds ON p.project_id = ds.project_id
WHERE ds.size_gb > 10
  AND ds.last_updated >= CURRENT_DATE - INTERVAL 30 DAY;
Data Transfer Report: 
Succeeded to copy 42 apps, failed to deal with 5 apps