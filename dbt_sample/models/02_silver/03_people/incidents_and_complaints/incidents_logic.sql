WITH incidents AS (
    SELECT 
        person_id,
        incident_id,
        incident_date,
        hr_business_partner_name,
        hr_severity_category,
        hr_notes
    FROM {{ ref('workday_incidents_table_source')}}
),

staff AS (
    SELECT * FROM {{ ref('ppl_fte_headoffice_workday_logic')}}
),

staff_incidents AS (
    SELECT * from staff
    LEFT JOIN incidents ON staff.person_id = incidents.person_id
)


SELECT *,
    xxhash64(person_id, incident_id) AS key_hash
FROM staff_incidents
