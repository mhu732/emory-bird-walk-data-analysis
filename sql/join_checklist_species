SELECT filtered_checklists.*,
    checklist_species.common_name,
    checklist_species.observation_count
FROM filtered_checklists
    LEFT JOIN checklist_species
        ON filtered_checklists.checklist_id = checklist_species.checklist_id
        AND checklist_species.approved = 1
        AND checklist_species.category = "species"
ORDER BY 
    observation_date, 
    STR_TO_DATE(filtered_checklists.start_time, "%h:%i %p"), 
    checklist_id, 
    common_name;