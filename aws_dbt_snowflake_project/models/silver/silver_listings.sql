{{config(materialized = 'incremental',unique_key = 'listing_id',)}}

select 
  listing_id,
  host_id,
  property_type,
  city,
  room_type,
  bedrooms,
  bathrooms,
  accommodates,
  created_at,
  price_per_night,
  {{tag('price_per_night')}} as price_per_night_tag
from {{ ref('bronze_listings') }}