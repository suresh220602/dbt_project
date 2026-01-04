with dedup as (
  select 
      *,
      row_number() over (partition by id order by update_date desc) as dedup_rank
  from {{ source('source', 'items') }}
)

select 
    id,
    name,
    category,
    update_date
from dedup
where dedup_rank = 1
