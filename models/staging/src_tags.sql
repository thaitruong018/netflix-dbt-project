
{{ config(materialized = 'table') }}
with raw_tags as (
    select * from movielens.raw.raw_tags
)
select 
userid as user_id
,movieId as movie_id
,tag
,to_timestamp_ntz(timestamp) as rating_timestamp 
from raw_tags