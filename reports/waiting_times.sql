select
    repo,
    avg(hours) as average_hours,
    max(hours) as worst
from waiting_times
where day > current_date - 30
group by repo
order by average_hours desc;

-- AM04: returns every column, the table schema is not in this repository
select * from waiting_times  -- noqa: AM04
where repo = 'octo/demo';
