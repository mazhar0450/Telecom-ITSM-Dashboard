
-- Incident

SELECT COUNT(*) AS IncidentCount FROM Incident

SELECT COUNT(*) AS IncidentCount FROM Incident where closed_at is null

SELECT COUNT(*) AS IncidentCount FROM Incident where closed_at is not null

SELECT COUNT(*) AS IncidentCount FROM Incident where change_id is not null

SELECT COUNT(*) AS IncidentCount FROM Incident where problem_id is not null

-- Count incidents by priority
SELECT Priority, COUNT(*) AS IncidentCount
FROM Incident
GROUP BY Priority;
Select * from Incident
-- Average resolution time per priority
SELECT Priority,
       AVG(DATEDIFF(HOUR, opened_at, closed_at)) AS AvgResolutionHours
FROM Incident
WHERE closed_at IS NOT NULL
GROUP BY Priority;

-- Top 5 assigned_group by incident volume
SELECT assigned_group, COUNT(*) AS IncidentCount
FROM Incident
GROUP BY assigned_group
ORDER BY IncidentCount DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;

-- Top 5 assignees  by incident volume
SELECT assignee, COUNT(*) AS IncidentCount
FROM Incident
GROUP BY assignee
ORDER BY IncidentCount DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;



-- Change

-- Count changes by type
SELECT change_type, COUNT(*) AS ChangeCount
FROM Change
GROUP BY change_type;

-- Count changes by Status
SELECT Status, COUNT(*) AS ChangeCount
FROM Change
GROUP BY Status;

-- Changes linked to incidents
SELECT c.change_id, c.service_id, i.incident_id
FROM Change c
JOIN Incident i ON c.change_id = i.change_id;

-- Problem

-- Problems by status
SELECT Status, COUNT(*) AS ProblemCount
FROM Problem
GROUP BY Status;

-- Problems linked to incidents
SELECT p.problem_id, p.priority, COUNT(i.incident_id) AS LinkedIncidents
FROM Problem p
LEFT JOIN Incident i ON p.problem_id = i.problem_id
GROUP BY p.problem_id, p.priority;


