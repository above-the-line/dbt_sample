WITH contract_list AS (
    SELECT 
        employee_id,
        contract_id,
        contract_date
    FROM
        {{ ref('chris21_employee_contract_bridge_source')}}
),

contract_bodies AS (
    SELECT
        contract_id,
        offer_made_by,
        employment_offer_value
    FROM
        {{ ref('chris21_employee_contract_table_source')}}
),

employee_contracts AS (
    l.employee_id AS person_id,
    l.contract_id AS contract_id,
    l.contract_date AS contract_date,
    b.offer_made_by
    b.employment_offer_value
    FROM contract_list l
    LEFT JOIN contract_bodies b ON l.contract_id = b.contract_id
)

SELECT * from employee_contracts