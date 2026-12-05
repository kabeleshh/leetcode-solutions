with a as (select distinct book_id, sum(case when session_rating >= 4 then 1 else 0 end) over (partition by book_id) as good_rate, sum(case when session_rating <= 2 then 1 else 0 end) over (partition by book_id) as avg_rate, max(session_rating) over (partition by book_id) as max_rate, min(session_rating) over (partition by book_id) as min_rate, count(session_id) over (partition by book_id) as cnt_read_session from reading_sessions)

select b.*, (a.max_rate - a.min_rate) as rating_spread, round(((a.good_rate + a.avg_rate)::numeric/cnt_read_session),2) as polarization_score from books b
join a on b.book_id = a.book_id
where cnt_read_session > 4 and good_rate > 0 and avg_rate > 0 and ((a.good_rate + avg_rate)::numeric/cnt_read_session) >= 0.6
order by polarization_score desc, b.title desc;