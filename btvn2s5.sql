-- sai là do câu lệnh hiện tại chỉ lấy 5 dòng dữ liệu đầu tiên mà nó tìm thấy trong bảng 
-- mà không quan tâm đến thời gian lấy là khoảng thời gian nào 

create database restaurant ; 
use restaurant ; 

create table banner (
id int primary key auto_increment , 
restaurant_name varchar(20) not null, 
created_at date not null 
); 

insert into banner(restaurant_name, created_at) 
values 
('Phở Lý Quốc Sư', '2023-01-15'), 
('Bún chả Obama', '2024-01-24'), 
('Bánh Mì Huỳnh Hoa','2025-02-28'), 
('Gà Rán KFC', '2026-04-14'), 
('Highlands Coffee', '2025-02-25'), 
('pizza 4P', '2023-10-23') ; 

select restaurant_name, created_at  
from banner 
order by created_at desc 
limit 5; 


