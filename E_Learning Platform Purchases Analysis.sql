create database if not exists elearning_db;
use elearning_db;
create table if not exists learners(
learner_id int auto_increment primary key,
full_name varchar(100),
country varchar(50)
);
create table if not exists courses(
course_id int primary key,
course_name varchar(50),
category varchar(30),
unit_price decimal(10,2)
);
create table if not exists purchases(
purchase_id int primary key unique,
learner_id int,
course_id int,
quantity int,
purchase_date date,
check(quantity>0),
foreign key (learner_id) references learners(learner_id),
foreign key (course_id) references courses(course_id)
);
insert into learners(learner_id, full_name, country) values
(1, "Ashok", "India"),
(2, "Dev", "UK"),
(3, "Jhon", "USA"),
(4, "Patrick", "Australia"),
(5, "Rahul", "India"),
(6, "Mohammed", "UAE");
insert into courses(course_id, course_name, category, unit_price) values
(101, "AI", "Beginner", 8000.00),
(102, "Machine Learning", "Intermediate", 6500.00),
(103, "Auto Cad", "Advanced", 6200.00),
(104, "Phyton Programming", "Intermediate", 7000.00),
(105, "Data Science", "Advanced", 10000.00),
(106, "Java Programming", "Advanced", 6000.00);
insert into purchases(purchase_id, learner_id, course_id, quantity, purchase_date) values
(501, 1, 101, 1, '2026-01-07'),
(502, 1, 103, 2, '2026-01-12'),
(503, 2, 102, 2, '2026-02-01'),
(504, 2, 105, 1, '2026-02-05'),
(505, 5, 104, 2, '2026-02-15'),
(506, 3, 103, 1, '2026-03-01'),
(507, 4, 101, 1, '2026-03-10'),
(508, 6, 106, 3, '2026-04-25'),
(509, 4, 104, 2, '2026-05-12');
select l.full_name as Learner_Name, c.course_name as Course_Name,
    c.category as Category, p.quantity as Quantity,
    format(p.quantity * c.unit_price, 2) as Total_Amount,
    p.purchase_date as Purchase_Date from learners l
inner join purchases p on l.learner_id = p.learner_id
inner join courses c on p.course_id = c.course_id
order by p.quantity * c.unit_price desc;
select c.course_name, c.category, p.quantity from courses c
left join purchases p on c.course_id=p.course_id;
select l.full_name, l.country, p.quantity from learners l 
right join purchases p on l.learner_id=p.learner_id;
select l.full_name as Learner_Name, l.country,
sum(p.quantity * c.unit_price) as Total_Spending from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on p.course_id = c.course_id
group by l.full_name, l.country
order by Total_Spending desc;
select c.course_name, p.quantity from courses c 
join purchases p on p.course_id=c.course_id
order by p.quantity desc
limit 3;
select c.category as Category,
sum(p.quantity * c.unit_price) as Total_Revenue,
count(distinct p.learner_id) as Unique_Learners from courses c
join purchases p on c.course_id = p.course_id
group by c.category
order by Total_Revenue desc;
select l.full_name as Learner_Name,
count(distinct c.category) as Total_Categories from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on p.course_id = c.course_id
group by l.full_name
having Total_Categories>1;
select c.course_id, c.course_name, c.category, c.unit_price from courses c
join purchases p on c.course_id = p.course_id
where p.purchase_id is null;
select full_name as Learner_Name, Total_spending from
(select l.full_name,
sum(p.quantity * c.unit_price) as Total_spending from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on p.course_id = c.course_id
group by l.full_name
) as learner_totals
where Total_spending >
(select avg(Total_spending) from (
	select sum(p.quantity * c.unit_price) as Total_spending from learners l
	join purchases p on l.learner_id = p.learner_id
	join courses c on p.course_id = c.course_id
	group by l.learner_id) as average_spending
);
select * from Courses
where unit_price > any 
(select unit_price from Courses
    where category = 'Beginner'
);
select l.learner_id, l.full_name as Learner_Name, l.country as Country,
sum(p.quantity * c.unit_price) as Total_Spending from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on p.course_id = c.course_id
group by l.learner_id, l.full_name, l.country
having sum(p.quantity * c.unit_price) >
(select avg(country_spending) from
    (select l2.learner_id, 
		sum(p2.quantity * c2.unit_price) as country_spending from learners l2
        join purchases p2 on l2.learner_id = p2.learner_id
        join courses c2 on p2.course_id = c2.course_id
        where l2.country = l.country
        group by l2.learner_id
    ) as country_average
);

with learner_spending as
(select l.learner_id, l.full_name AS Learner_Name,
	sum(p.quantity * c.unit_price) as Total_Spending from learners l
    join purchases p on l.learner_id = p.learner_id
    join courses c on p.course_id = c.course_id
    group by l.learner_id, l.full_name
)
select learner_id, Learner_Name, Total_Spending from learner_spending
where Total_Spending > 10000
order by Total_Spending desc;
select l.learner_id, l.full_name AS Learner_Name,
    sum(p.quantity * c.unit_price) as Total_Spending,
    case
        when sum(p.quantity * c.unit_price) > 15000
        then 'High Value'
        when sum(p.quantity * c.unit_price) >= 8000
        then 'Medium Value' else 'Low Value'
    end  as Learner_Category from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on p.course_id = c.course_id
group by l.learner_id, l.full_name
order by Total_Spending desc;
select c.course_id, c.course_name, c.category,
coalesce(COUNT(p.purchase_id), 0) as Purchase_Count from courses c
join purchases p on c.course_id = p.course_id
group by c.course_id, c.course_name, c.category
order by Purchase_Count desc;

create view category_performance_view as
select c.category as Category,
    sum(p.quantity * c.unit_price) as Total_Revenue,
    count(p.purchase_id) as Number_of_Purchases,
    round(sum(p.quantity * c.unit_price) /
        nullif(count(p.purchase_id), 0),2) as Average_Revenue_Per_Purchase from courses c
join purchases p on c.course_id = p.course_id
group by c.category;
select*from category_performance_view;
select date_format(p.purchase_date, '%Y-%m') as Purchase_Month,
count(p.purchase_id) as Total_Transactions,
sum(p.quantity) as Total_Quantity,
format(sum(p.quantity * c.unit_price), 2) as Monthly_Revenue from purchases p
join courses c on p.course_id = c.course_id
group by date_format(p.purchase_date, '%Y-%m')
order by Purchase_Month;








