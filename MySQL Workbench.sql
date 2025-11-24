-- Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL (20 điểm)
-- Câu 1. Tạo CSDL và các bảng 

create database  LibraryManagement;
use  LibraryManagement;
create table Books(
BookId VARCHAR(10) primary key,
Title VARCHAR(100) not null,
Author VARCHAR(100),
Price DECIMAL(10, 2),
Quantity INT
);
create table Readers(
ReaderId VARCHAR(10) primary key,
ReaderName VARCHAR(100) not null,
PhoneNumber VARCHAR(15) unique ,
Address VARCHAR(255)
);
create table BorrowRecords(
ReaderId VARCHAR(10),
foreign key (ReaderId) references Readers(ReaderId),
BookId VARCHAR(10), 
foreign key (BookId) references Books(BookId),
BorrowDate DATE,
ReturnDate DATE,
BorrowedQuantity INT not null,
primary key (ReaderId,BookId)
);

-- Câu 2: Thêm dữ liệu (15 điểm)
-- Viết các lệnh để thêm dữ liệu mẫu vào 3 bảng như sau:

insert into Books (BookId,Title,Author,Price,Quantity)
values 
       ('S001', 'Dac Nhan Tam', 'Dale Carnegie', 80000, 20),
       ('S002', 'Nha Gia Kim', 'Paulo Coelho', 75000, 15),
       ('S003', 'De Men Phieu Luu Ky', 'To Hoai', 50000, 30);


insert into Readers (ReaderId,ReaderName,PhoneNumber,Address)
values
       ('DG01', 'Nguyen Thi Hue', '0987654321', 'Ha Noi'),
       ('DG02', 'Tran Van Nam', '0981122334', 'Hai Duong'),
       ('DG03', 'Le Thi Lan', '0989988776', 'Ha Noi'),
       ('DG04', 'Pham Minh Khoi', '0912345678', 'Da Nang'),
       ('DG05', 'Hoang Van Dat', '0905123456', 'Ha Noi');


insert into BorrowRecords (ReaderId,BookId,BorrowDate,ReturnDate,BorrowedQuantity)
values
        ('DG01', 'S001', '2023-11-01', '2023-11-08', 1),
		('DG01', 'S002', '2023-11-05', '2023-11-12', 2),
		('DG02', 'S001', '2023-11-10', NULL, 1), -- (Chưa trả)
		('DG03', 'S003', '2023-11-15', '2023-11-20', 3),
        ('DG04', 'S002', '2023-11-15', NULL, 1), -- (Chưa trả)
        ('DG04', 'S003', '2023-11-18', NULL, 2), -- (Chưa trả)
        ('DG05', 'S001', '2023-11-20', '2023-11-25', 1);

-- Câu 3: Cập nhật dữ liệu (10 điểm)
-- Viết các lệnh để thực hiện các yêu cầu sau:
-- Cập nhật giá tiền (Price) của sách 'S001' thành 90000.
update books
set Price = '90000'
where  BookId ='S001' ;
-- Cập nhật ngày trả (ReturnDate) cho độc giả 'DG02' mượn sách 'S001' thành '2023-11-17'.
update BorrowRecords
set ReturnDate ='2023-11-17'
where  BookId ='S001' and ReaderId ='DG02' ;
-- Xóa thông tin mượn sách của độc giả 'DG05' với sách 'S001'.
delete from  BorrowRecords
where ReaderId = 'DG05' and BookId ='S001';

-- PHẦN 3: TRUY VẤN DỮ LIỆU - (50 điểm)
-- Câu 4: Truy vấn cơ bản (30 điểm)
-- Hãy viết các câu lệnh để thực hiện yêu cầu sau:

-- 1 Lấy ra danh sách các sách (BookId, Title, Author) của tác giả 'To Hoai'.
select BookId, Title, Author 
from books 
where Author = 'To Hoai';

-- 2 Lấy ra danh sách các độc giả (ReaderId, ReaderName) có địa chỉ tại 'Ha Noi'.
select ReaderId, ReaderName 
from Readers 
where Address = 'Ha Noi';

-- 3 Lấy ra danh sách mượn sách (ReaderId, BookId, BorrowDate) mà chưa có ngày trả.
select ReaderId, BookId, BorrowDate 
from BorrowRecords
where ReturnDate is  null;

-- 4  Tìm các sách có tên (Title) chứa từ "Nhan".
select Title 
from books 
where Title like '%Nhan%';

-- 5 Lấy ra danh sách mượn sách, sắp xếp theo Số lượng sách mượn (BorrowedQuantity) giảm dần.
select ReaderId,BookId,BorrowedQuantity
from borrowrecords 
order by BorrowedQuantity desc;
-- 6 Lấy ra thông tin của 1 cuốn sách có giá tiền cao nhất.
 select BookId,Title,Author,Price,Quantity 
 from Books
 order by Price desc
 limit 1;
--  Câu 5: Truy vấn nâng cao (20 điểm)
-- Hãy viết các câu lệnh để thực hiện yêu cầu sau:

-- 1 Thống kê tổng số lượng sách đã được mượn cho mỗi mã sách (BookId) dựa trên bảng BorrowRecords.
select BookId ` mã sách `,sum(BorrowedQuantity) `số lượng sách đã được mượn cho mỗi mã sách`
from borrowrecords
group by BookId;

 
 -- 2 Đếm số lần mượn sách của từng độc giả (ReaderId). Hiển thị: ReaderId, BorrowedTimes.
 select ReaderId ` mã đọc giả `,BorrowDate `BorrowedTimes thời gian mượn`,sum(BorrowedQuantity) `số lần mượn sách của từng độc giả`
from borrowrecords
group by ReaderId, BorrowDate;
 
 -- 3 Tìm những độc giả (ReaderId) đã mượn tổng cộng ít nhất 3 cuốn sách.
 select ReaderId,sum(BorrowedQuantity)  from borrowrecords 
 group by ReaderId 
having sum(BorrowedQuantity) >= 3;