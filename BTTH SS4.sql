create database quanlynhansu;
use quanlynhansu;
-- task 1
create table phongban(
maphongban int primary key auto_increment,
tenphongban varchar(50)
);
create table nhanvien(
manhanvien int primary key auto_increment,
hoten varchar(200) not null,
email varchar(200),
ngayvaolam date,
maphongban int
);
alter table nhanvien
add constraint fk_nhanvien_phongban
foreign key(maphongban) references phongban(maphongban);
-- task 2
INSERT INTO phongban (tenphongban)
VALUES
    ('Nhân sự'),
    ('Kế toán'),
    ('IT');
INSERT INTO NhanVien (hoten, email, ngayvaolam, maphongban)
VALUES
    ('Nguyễn Văn Nam', 'nam.nv@example.com', '2024-05-10', 1),
    ('Phạm Thị Thu', 'thu.pt@example.com', '2023-12-01', 2);







