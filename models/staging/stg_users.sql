with source as (
    select * from {{ source('raw', 'users') }}
),
renamed as (
    select
        id as user_id,
        first_name,
        last_name,
        email,
        created_at
    from source
)
select * from renamed
