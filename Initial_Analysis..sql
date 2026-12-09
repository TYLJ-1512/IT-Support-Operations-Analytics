SELECT
COUNT(*) AS total_tickets
FROM support_tickets;

SELECT
ROUND(AVG(resolution_hours), 2)
AS average_resolution_hours
FROM support_tickets
WHERE status = 'Closed';

SELECT
COUNT(*) FILTER (
WHERE escalated = 'Yes'
) AS escalated_tickets,
COUNT(*) AS total_tickets,
ROUND(
COUNT(*) FILTER (
WHERE escalated = 'Yes'
) * 100.0 / COUNT(*),
2
) AS escalation_rate
FROM support_tickets;

SELECT
COUNT(*) FILTER (
WHERE status = 'Closed'
AND resolution_hours <= sla_target_hours
) AS total_meeting_sla,
COUNT(*) FILTER (
WHERE status = 'Closed'
) AS total_closed_tickets,
ROUND(
COUNT(*) FILTER (
WHERE status = 'Closed'
AND resolution_hours <= sla_target_hours
) * 100.0
/
NULLIF(
COUNT(*) FILTER(
WHERE status = 'Closed'
), 0
),
2
)AS sla_compliance_percentage
FROM support_tickets;