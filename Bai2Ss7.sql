create database Bai2Ss7;
use Bai2Ss7;
select sum(total_spent)
from (
	select student_id, sum(amount) as total_spent
    from payments
    group by student_id
    having sum(amount)>10000000
    ) As t;
