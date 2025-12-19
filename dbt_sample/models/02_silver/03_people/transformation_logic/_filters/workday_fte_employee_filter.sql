SELECT *
FROM {{ref('thesource')}}
WHERE 
    (employee_class LIKE '%Full%'
    OR employee_class LIKE '%FTE%'
    OR employee_class LIKE '%Perm%'
    )
AND dbt_valid_to IS NULL