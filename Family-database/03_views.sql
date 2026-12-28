-- Ages, lifetime totals and next birthdays, calculated on every query
CREATE VIEW family_ages AS
SELECT
    m.id,
    m.full_name,
    m.relationship,
    m.gender,
    m.date_of_birth,
    CASE WHEN m.date_of_death IS NULL THEN 'Alive' ELSE 'Dead' END AS status,
    m.date_of_death,
    format(CASE WHEN m.date_of_death IS NULL
                THEN '%s years, %s months, %s weeks, %s days, %s hours, %s minutes, %s seconds'
                ELSE '%s years, %s months, %s weeks, %s days' END,
        date_part('year',  a),
        date_part('month', a),
        date_part('day',   a)::int / 7,
        date_part('day',   a)::int % 7,
        date_part('hour',  a),
        date_part('minute',a),
        floor(date_part('second', a))
    ) AS age,

    -- Whole totals from birth until now (or until death)
    date_part('year', a)::int                               AS total_years,
    (date_part('year', a) * 12 + date_part('month', a))::int AS total_months,
    floor(secs / 604800)::bigint                            AS total_weeks,
    floor(secs / 86400)::bigint                             AS total_days,
    floor(secs / 3600)::bigint                              AS total_hours,
    floor(secs / 60)::bigint                                AS total_minutes,
    floor(secs)::bigint                                     AS total_seconds,

    -- Next birthday (empty for people who have died)
    b.next_birthday,
    b.next_birthday - m.today AS days_to_birthday,
    date_part('year', age(b.next_birthday, m.date_of_birth))::int AS turning,

    f.full_name  AS father,
    mo.full_name AS mother,
    m.marital_status,
    m.spouse_name,
    m.state_of_origin,
    m.current_city,
    m.home_address,
    m.phone_number,
    m.email,
    m.photo_path
FROM (
    SELECT *,
           age(end_at, start_at)                 AS a,
           EXTRACT(EPOCH FROM end_at - start_at) AS secs
    FROM (
        SELECT *,
               (now() AT TIME ZONE 'Africa/Lagos')::date AS today,
               CASE WHEN date_of_death IS NULL
                    THEN date_of_birth + time_of_birth
                    ELSE date_of_birth::timestamp END AS start_at,
               COALESCE(date_of_death::timestamp,
                        now() AT TIME ZONE 'Africa/Lagos') AS end_at
        FROM family_members
    ) t
) m
LEFT JOIN family_members f  ON f.id  = m.father_id
LEFT JOIN family_members mo ON mo.id = m.mother_id
-- first birthday that falls today or later (29 Feb becomes 28 Feb in other years)
LEFT JOIN LATERAL (
    SELECT (m.date_of_birth + make_interval(years => n))::date AS next_birthday
    FROM generate_series(0, 150) AS n
    WHERE m.date_of_death IS NULL
      AND (m.date_of_birth + make_interval(years => n))::date >= m.today
    ORDER BY n
    LIMIT 1
) b ON TRUE
ORDER BY m.date_of_birth;
