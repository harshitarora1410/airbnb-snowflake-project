{{config(materialized = 'incremental', unique_key= 'booking_id')}}

select 
  booking_id,
  BOOKING_DATE,
  LISTING_ID,
  {{multiply('nights_booked', 'booking_amount', 2)}} as total_amount,
   CLEANING_FEE,
   SERVICE_FEE,
   BOOKING_STATUS,
  created_at
from
 {{ ref('bronze_bookings') }}