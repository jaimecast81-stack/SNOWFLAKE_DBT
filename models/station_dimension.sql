

WITH BIKE AS (

    select
    START_STATION_ID as STATION_ID,
    start_station_name AS STATION_NAME,
    START_LAT AS START_LAT ,
    START_LNG AS START_LNG

    from {{ source('demo', 'bike') }}
    where started_at != 'started_at'
)

select
*
from bike
