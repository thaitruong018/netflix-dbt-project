select 
    movie_id
    ,tag_id
    ,relevance_score
from {{ ref('fct_genome_scores') }}
where 1=1
    and relevance_score<=0

