# Báo cáo so sánh hiệu năng (Execution Time)

## Trước khi tạo Index (Seq Scan)

Engine phải thực hiện quét toàn bộ bảng (**Sequential Scan**) để đối chiếu từng dòng, dẫn đến thời gian thực thi lớn và tốn tài nguyên I/O khi dữ liệu tăng cao.

![Before Index](./images/bofore_index.png)

## Sau khi tạo Index (Index Scan)

Engine chuyển sang truy vết trực tiếp qua cấu trúc **B-Tree** (**Index Scan**), giúp thời gian tìm kiếm giảm mạnh từ hàng chục/hàng trăm mili-giây xuống dưới 1 ms (**< 1ms**).

![After Index](./images/after_index.png)
