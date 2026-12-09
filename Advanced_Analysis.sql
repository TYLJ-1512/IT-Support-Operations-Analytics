SELECT 
DATE_TRUNC('month', date_created)
AS ticket_month,
COUNT(*) AS total_tickets
FROM support_tickets
GROUP BY
DATE_TRUNC('month', date_created)
ORDER BY
ticket_month;

SELECT
category, COUNT(*) AS total_tickets,
ROUND( AVG(resolution_hours), 2
) AS average_resolution_hours
FROM support_tickets
WHERE status = 'Closed'
GROUP BY category
ORDER BY average_resolution_hours DESC;

SELECT 
priority, COUNT(*) AS total_tickets,
COUNT(*) FILTER(
WHERE escalated = 'Yes'
) AS escalated_tickets,
ROUND(
COUNT(*) FILTER(
WHERE escalated = 'Yes'
) * 100.0 / COUNT(*),
2
) AS escalation_rate
FROM support_tickets
GROUP BY priority
ORDER BY escalation_rate DESC;

SELECT
category,
COUNT(*) AS total_tickets,
COUNT(*) FILTER ( 
WHERE reopened = 'Yes'
)AS reopened_tickets,
ROUND(
COUNT(*) FILTER (
WHERE reopened = 'Yes'
) * 100.0 / COUNT(*),
2
) AS reopening_rate
FROM support_tickets
GROUP BY category
ORDER BY reopening_rate DESC;

SELECT 
category,
COUNT(*) FILTER (
WHERE status = 'Closed'
) AS total_closed_tickets,
COUNT(*) FILTER (
WHERE status = 'Closed'
AND resolution_hours <= sla_target_hours
) AS tickets_meeting_sla,
ROUND(
COUNT(*)
FILTER (
WHERE status = 'Closed'
AND resolution_hours <= sla_target_hours
) * 100.0
/
NULLIF(
COUNT(*) FILTER (
WHERE status = 'Closed'
), 0
),2
) AS sla_compliance_percentage
FROM support_tickets
GROUP BY category 
ORDER BY sla_compliance_percentage ASC;