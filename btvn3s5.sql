
create database boom ; 
use boom; 
create table drivers ( 
id int primary key auto_increment, 
driver_name varchar(20) not null , 
status varchar(10) not null , 
trust_score int ,  
distance_km decimal(18,2)
); 

insert into drivers (driver_name, status, trust_score, distance_km) 
values 
 ('Nguyễn Văn Tiến', 'AVAILABLE', 85, 1.2),  
('Trần Thị Linh', 'AVAILABLE', 95, 1.5),    
('Lê Văn Cao', 'AVAILABLE', 82, 1.5),      
('Phạm Văn Chung', 'AVAILABLE', 75, 0.5),    
('Hoàng Hoa Thám', 'LOCKED', 99, 0.8),       
('Đỗ văn Hoa ', 'AVAILABLE', 90, 3.0),      
('Bùi Thiên Sơn', 'BUSY', 88, 1.0);          

select id, driver_name, status, trust_score, distance_km 
from drivers 
where 
status = 'AVAILABLE' AND trust_score >= 80 
order by 
distance_km ASC, 
trust_score desc; 
