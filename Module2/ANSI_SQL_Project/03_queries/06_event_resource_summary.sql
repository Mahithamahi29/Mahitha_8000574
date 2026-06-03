-- Exercise 6: Event Resource Summary
USE eventdb;

SELECT 
    e.title,
    COUNT(CASE WHEN r.resource_type = 'pdf' THEN 1 END) as pdfs,
    COUNT(CASE WHEN r.resource_type = 'image' THEN 1 END) as images,
    COUNT(CASE WHEN r.resource_type = 'link' THEN 1 END) as links,
    COUNT(r.resource_id) as total_resources
FROM Events e
LEFT JOIN Resources r ON e.event_id = r.event_id
GROUP BY e.event_id, e.title
ORDER BY total_resources DESC;