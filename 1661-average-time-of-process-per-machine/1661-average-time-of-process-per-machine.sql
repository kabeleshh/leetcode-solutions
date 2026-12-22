select machine_id, round(avg(proc::numeric),3) as processing_time from (select machine_id, max(timestamp) - min(timestamp) as proc from Activity
group by machine_id, process_id)
group by machine_id;