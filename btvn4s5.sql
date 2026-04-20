create database restaurant ; 
use restaurant ; 

create table orders ( 
orderId int primary key , 
customerName varchar(50) , 
status varchar(20), 
reason varchar(30)
); 
INSERT INTO Orders (orderId, customerName, status, reason) VALUES
(1, 'Nguyen Van Long', 'SUCCESS', NULL),                            
(2, 'Tran Thi Tuyet', 'FAILED', 'KHACH_HUY'),        
(3, 'Le Van Cao', 'SUCCESS', NULL),        
(4, 'Pham Van Chung', 'FAILED', 'QUAN_DONG_CUA'),                   
(5, 'Hoang Thi Loan', 'FAILED', 'SAI_DIA_CHI'),                    
(6, 'Ngo Van Kieu', 'FAILED', 'BOM_HANG'),                        
(7, 'Dang Van Long', 'FAILED', 'KHONG_CO_TAI_XE'), 
(8, 'Vu Hoang Anh', 'FAILED', 'KHONG_CO_TAI_XE');      

select * from orders 
where reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG') ; 
          
-- PHAN TICH BANG SO SANH CHI TIET 
-- tiêu chí                   sử dụng OR                                         sử dụng IN 
-- mức độ code sạch          bị lặp lại khá nhiều khi ds dài                gọn gàng , dễ hiểu hơn 
-- khả năng mở rộng          khó vì câu lệnh SQL quá dài                    tốt hơn vì câu lệnh ngắn 
-- hiệu năng               kém hơn vì phải chạy qua nhiều đk riêng lẻ       hiệu năng tốt hơn vì đc xử lý giống như 1 danh sách đã được sắp xếp 
          