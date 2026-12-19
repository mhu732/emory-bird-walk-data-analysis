CREATE TABLE filtered_checklists AS
WITH cte_lullwater AS (
    SELECT *
    FROM checklists
        WHERE locality_name = "Lullwater Preserve, Emory President's Estate"
            AND all_species_reported = "1" -- filter out incomplete checklists
            AND MONTH(observation_date) BETWEEN 1 AND 5 -- Jan to May
            AND observation_type = "Traveling"
            AND duration_min <= 120
            AND start_time >= "08:00:00"
            AND start_time <=  "20:00:00"
        ORDER BY observation_date, start_time DESC
)
SELECT 
    checklist_id,
    DATE_FORMAT(observation_date, "%Y-%m-%d") AS observation_date,
    TIME_FORMAT(start_time, "%h:%i %p") AS start_time,
    duration_min,
    effort_distance_km,
    observer_id,
    num_observers,
    observation_type
FROM cte_lullwater
    -- for checklists with group_id, keep only one copy
    WHERE group_id IS NULL
        OR checklist_id IN (
            SELECT MIN(checklist_id)
            FROM cte_lullwater
            WHERE group_id IS NOT NULL
            GROUP BY group_id
        )
ORDER BY observation_date, start_time;