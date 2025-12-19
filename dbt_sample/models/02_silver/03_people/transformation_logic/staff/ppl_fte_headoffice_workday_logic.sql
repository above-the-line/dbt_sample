WITH personal_info AS (
    SELECT 
        person_id,
        fname,
        lname,
        dob,
        gender
    FROM {{ ref('workday_fte_employee_filter') }}
),

contracts AS (
    SELECT
        person_id,
        contract_date,
        employment_offer_value
    FROM {{( ref('chris21_employment_contracts_logic'))}}
),

head_office_ftes AS (
    SELECT *
    FROM personal_info p
    LEFT JOIN contracts c ON
    p.person_id = c.person_id
    ORDER BY person_id
)

SELECT * FROM head_office_ftes