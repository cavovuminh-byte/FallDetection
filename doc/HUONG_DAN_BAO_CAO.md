# Hướng dẫn viết báo cáo đồ án FallDetection

> Tài liệu này dựa trên mã nguồn FallDetection trong workspace: ứng dụng phân tích webcam/video bằng YOLO11n Pose và có thể kết hợp dữ liệu MPU6050 qua ESP32/Wokwi. Kiểm tra lại tên file, phiên bản và kết quả trên đúng bản mã nguồn mà nhóm nộp.

## 1. Bố cục báo cáo gợi ý

### Bìa và phần đầu

- Tên trường, khoa/bộ môn, tên đề tài.
- Họ tên và mã số sinh viên; giảng viên hướng dẫn; lớp; địa điểm và năm.
- Lời cảm ơn, nhận xét/phiếu chấm nếu trường yêu cầu.
- Tóm tắt tiếng Việt và từ khóa; abstract tiếng Anh nếu mẫu báo cáo yêu cầu.
- Mục lục, danh mục hình/bảng, danh mục từ viết tắt.

### Chương 1 — Giới thiệu đề tài

Nêu vấn đề té ngã, nhu cầu phát hiện và cảnh báo, mục tiêu, phạm vi, đối tượng sử dụng dự kiến và giới hạn. Làm rõ đây là đồ án thử nghiệm, không phải thiết bị y tế hay hệ thống an toàn được chứng nhận.

### Chương 2 — Cơ sở lý thuyết và công nghệ

Giới thiệu thị giác máy tính, YOLO Pose và keypoint; tư thế đứng/nằm và theo dõi chuyển động theo thời gian; cảm biến IMU MPU6050 (gia tốc kế, con quay hồi chuyển); ESP32, I2C, Serial/RFC2217, Tkinter, OpenCV và Wokwi. Chỉ trình bày những công nghệ nhóm thực sự sử dụng. Trích dẫn tài liệu gốc cho thuật toán, thư viện, bộ dữ liệu và hình ảnh.

### Chương 3 — Phân tích và thiết kế hệ thống

Mô tả yêu cầu chức năng (chọn webcam/video, phân tích tư thế, đọc sensor, cảnh báo, ghi log) và phi chức năng (chạy CPU, giao diện, giới hạn tốc độ). Thêm sơ đồ kiến trúc và giải thích luồng:

```text
Webcam/video → YOLO Pose → keypoints → phân tích tư thế/chuyển động ─┐
                                                                     ├→ hợp nhất theo thời gian → cảnh báo/log
MPU6050 → ESP32 → Wokwi/Serial → phân tích gia tốc và gyro ──────────┘
```

Giải thích các trạng thái/cảnh báo trong đúng phiên bản mã nguồn. Nêu rõ video chạy độc lập không có IMU; ghép Wokwi trực tiếp vào video là dữ liệu mô phỏng trực tiếp, không phải cảm biến được ghi đồng bộ cùng lúc quay video.

### Chương 4 — Cài đặt và triển khai

Ghi cấu hình máy và phiên bản đã kiểm tra, thư viện chính, cách cài `requirements.txt`, cách chạy `run_app.bat` hoặc `python_app/gui.py`, cách mở video, webcam và Wokwi. Chụp ảnh giao diện khi chạy thật. Không đưa đường dẫn máy cá nhân, token/license, thông tin tài khoản hay toàn bộ thư mục `venv` vào báo cáo.

### Chương 5 — Thử nghiệm và đánh giá

Với mỗi thử nghiệm, ghi câu hỏi cần kiểm tra, máy/cấu hình, nguồn video hoặc dữ liệu, cách chia mẫu, nhãn chuẩn, ngưỡng, định nghĩa chỉ số và cách tính. Tách rõ tập huấn luyện, tập chọn cấu hình và tập đánh giá; tránh dùng cùng clip cho cả huấn luyện lẫn kiểm tra.

Có thể báo cáo các chỉ số phù hợp như:

- **TP, FP, FN, TN** theo định nghĩa rõ ràng ở cấp frame hoặc cấp video.
- Precision, recall, F1 và confusion matrix nếu có nhãn đáng tin cậy.
- Tỷ lệ clip té có cảnh báo; tỷ lệ clip sinh hoạt có báo nhầm.
- Thời điểm cảnh báo so với mốc bắt đầu té và độ trễ xử lý, kèm quy tắc chấm.
- Tốc độ xử lý/FPS hoặc thời gian mỗi frame trên cấu hình máy được ghi cụ thể.

Không chỉ ghi một con số accuracy nếu dữ liệu mất cân bằng. Nếu dùng kết quả đã có sẵn trong `results/`, nêu đúng tên báo cáo, bộ dữ liệu, số clip và giới hạn của phép đo. Kết quả trên một người hoặc các cú té diễn thử không đại diện cho mọi người và mọi tình huống.

### Chương 6 — Kết luận và hướng phát triển

Tóm tắt phần đã hoàn thành theo từng mục tiêu. Nêu hạn chế thực tế như che khuất/góc quay, một người hoặc lỗi gán ID, cảnh báo nhầm khi cúi/ngồi/nằm, khác biệt giữa video và thời gian thực, và việc IMU Wokwi là mô phỏng. Hướng phát triển nên gắn với hạn chế đo được: thêm người tham gia và góc quay, thử sensor thật, đồng bộ dữ liệu, mở rộng dữ liệu sinh hoạt và đánh giá độc lập.

Sau cùng đặt tài liệu tham khảo và phụ lục: hướng dẫn cài/chạy, bảng tham số, biểu mẫu thử nghiệm, ảnh giao diện, đoạn log minh họa và phần mã quan trọng nếu trường yêu cầu.

## 2. Hình và bảng nên chuẩn bị

- Sơ đồ kiến trúc phần cứng/phần mềm và luồng xử lý.
- Sơ đồ trạng thái phát hiện/cảnh báo.
- Ảnh giao diện khi chạy video, webcam và sensor; che thông tin riêng tư nếu có.
- Ảnh wiring MPU6050–ESP32 từ `diagram.json`/Wokwi.
- Bảng môi trường chạy, bộ dữ liệu, số mẫu theo lớp và tham số thử nghiệm.
- Bảng kết quả có định nghĩa chỉ số; confusion matrix nếu đủ nhãn.
- Một vài tình huống đúng, báo nhầm và bỏ sót, kèm giải thích ngắn.

Mỗi hình/bảng cần số thứ tự, tiêu đề, đơn vị, nguồn (nếu lấy từ nơi khác) và được nhắc tới trong nội dung. Không dùng ảnh minh họa như bằng chứng rằng một phép thử đã thực sự chạy.

## 3. Cách trình bày kết quả cho trung thực

- Phân biệt **cảnh báo nguy cơ sớm**, **nhắc kiểm tra tư thế nằm** và **xác nhận té**; không gọi tất cả là phát hiện té chính xác.
- Nói rõ chế độ đang thử: video độc lập, webcam, hay video ghép Wokwi.
- Nêu mốc nhãn và cửa sổ thời gian dùng để gọi một cảnh báo là đúng.
- Ghi số lượng mẫu và cách chọn mẫu; không suy rộng từ tập nhỏ thành hiệu năng ngoài thực tế.
- Báo cáo cả báo nhầm và bỏ sót, không chỉ các ví dụ thành công.
- Phân biệt số liệu đo được với nhận xét định tính; không tự suy ra độ chính xác từ vài clip demo.
- Ghi rõ phiên bản commit/mã nguồn và ngày chạy để kết quả có thể tái lập.

## 4. Khung nói khi bảo vệ (khoảng 7–10 phút)

1. **Vấn đề và mục tiêu** (1 phút): vì sao chọn đề tài, nhóm giải quyết phần nào.
2. **Thiết kế** (1–2 phút): camera, YOLO Pose, IMU, ESP32/Wokwi và cách hợp nhất.
3. **Demo** (2 phút): cho xem giao diện và một tình huống đã chuẩn bị; nêu trước demo dùng video độc lập hay có Wokwi.
4. **Đánh giá** (2–3 phút): dữ liệu, tiêu chí, kết quả đúng, báo nhầm/bỏ sót và giới hạn.
5. **Kết luận** (1 phút): phần hoàn thành và hướng cải thiện.

Chuẩn bị video dự phòng nếu webcam hoặc Wokwi gặp sự cố. Khi demo sensor, xác nhận rõ đây là Wokwi mô phỏng; không tạo tình huống té thật để thử.

## 5. Câu hỏi thường gặp

**Vì sao cần camera và IMU?** Camera mô tả tư thế/chuyển động nhìn thấy được; IMU bổ sung dấu hiệu gia tốc và quay. Mỗi nguồn riêng có thể thiếu hoặc nhầm, nên hệ thống phối hợp bằng chứng theo thời gian.

**YOLO Pose được huấn luyện riêng cho đồ án không?** Phiên bản trong workspace dùng YOLO11n Pose pretrained để trích keypoint; dự án có thêm các bộ phân loại nhẹ cho tư thế/chuyển động. Mô tả chính xác vai trò từng model theo mã nguồn và file trọng số đi kèm.

**Hệ thống có phát hiện mọi cú té không?** Không thể bảo đảm. Góc quay, che khuất, tốc độ, số người và dấu hiệu cảm biến ảnh hưởng kết quả; phải trình bày đây là nguyên mẫu thử nghiệm.

**Có thể chạy video mà không có Wokwi không?** Có. Video độc lập dùng cho phân tích hình ảnh; muốn thử kết hợp sensor thì bật chế độ Wokwi tương ứng và ghi rõ đây là dữ liệu cảm biến mô phỏng trực tiếp.

## 6. Trước khi nộp

- Đối chiếu báo cáo với đúng mã nguồn, README và file kết quả được nộp.
- Kiểm tra mọi con số, đơn vị, tên model, tên bộ dữ liệu và tài liệu tham khảo.
- Chạy lại demo trên máy sẽ bảo vệ; kiểm tra âm thanh, camera, video dự phòng và Wokwi nếu dùng.
- Xóa khỏi ảnh/chụp màn hình thông tin cá nhân, đường dẫn riêng, terminal có token hoặc dữ liệu nhạy cảm.
- Kiểm tra mẫu định dạng, đánh số trang, mục lục, chính tả, nguồn hình và quy định trích dẫn của trường.
