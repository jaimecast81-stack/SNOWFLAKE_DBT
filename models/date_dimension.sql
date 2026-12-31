WITH CTE AS (

    select
    TO_TIMESTAMP(started_at) as started_at,
    DATE(TO_TIMESTAMP(started_at)) AS DATE_STARTED_AT,
    HOUR(TO_TIMESTAMP(started_at)) AS HOUR_STARTED_AT,
    
    {{ get_type_of_day ('started_at') }} as DAY_TYPE,
    {{ function1 ('started_at') }},
    {{ get_season ('started_at') }} AS STATION_OF_YEAR

    from {{ source('demo', 'bike') }}
    where started_at != 'started_at'
)

select
*
from CTE