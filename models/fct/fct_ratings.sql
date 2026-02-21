{{ 
    config(
        materialized = 'incremental',
        on_schema_change = 'fail'
    )
}}

with src_ratings as (
    select * from {{ ref("src_ratings") }}

)
select 
    user_id
    ,movie_id
    ,rating 
    ,rating_timestamp 
from src_ratings 
where 1=1
and rating is not null 

{% if is_incremental() %}
    and rating_timestamp > (select max(rating_timestamp) from {{ this }} )
{% endif %}