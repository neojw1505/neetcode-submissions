-- Write your query below

-- 1. find max scores of each student
with max_scores as 
(
    select student_id, max(score) as score from exam_results group by student_id
),
-- 2. pick the lowest exam_id among the highest scores
min_exam_for_max_score as
(
    select e.student_id, min(exam_id) as exam_id, e.score
    from exam_results e
    join max_scores m
    on e.student_id = m.student_id and e.score = m.score
    group by e.student_id, e.score
)

select student_id, exam_id, score from min_exam_for_max_score order by student_id;