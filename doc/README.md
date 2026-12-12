# Tài liệu và cách chạy FallDetection

Hướng dẫn này dành cho Windows. Mã nguồn ứng dụng nằm trong thư mục `fallDetection_1` (thư mục có `requirements.txt`, `python_app` và `run_app.bat`). Nếu bạn mở project từ bản tải ZIP có thư mục lồng nhau, hãy mở đúng thư mục chứa các file này trong VS Code.

## Chạy nhanh

Mở PowerShell hoặc Terminal của VS Code tại `fallDetection_1`, rồi chạy:

```powershell
py -3.14 -m venv venv
.\venv\Scripts\python.exe -X utf8 -m pip install -r requirements.txt
.\venv\Scripts\python.exe -X utf8 python_app/gui.py
```

Hai lệnh đầu chỉ cần chạy lần đầu (hoặc khi tạo lại môi trường). Dự án cần Python 3.12–3.14 bản 64-bit có Tcl/Tk; Python 3.14 là bản đã kiểm tra. Lần chạy đầu cần Internet để cài thư viện và tải model YOLO `yolo11n-pose.pt`; PyTorch khiến bước cài đặt có thể mất thời gian. Không cần GPU.

Bạn cũng có thể nhấp đúp `run_app.bat` ngay trong thư mục dự án. Nếu máy chưa có `venv`, file này sẽ tự chọn Python 3.14, 3.13 hoặc 3.12 (64-bit), tạo môi trường và cài thư viện trước khi mở ứng dụng. Nếu máy chưa cài một trong các bản này, hãy cài Python từ [python.org](https://www.python.org/downloads/) rồi chạy lại. Lần đầu cần Internet và có thể mất vài phút. Nếu có lỗi, chạy các lệnh ở trên trong PowerShell để xem thông báo chi tiết.

Sau khi cài xong, có thể mở ứng dụng bằng cách nhấp đúp `run_app.bat` hoặc chạy lại:

```powershell
.\venv\Scripts\python.exe -X utf8 python_app/gui.py
```

## Dùng video demo

1. Trong ứng dụng, chọn **Video** → **Chọn video…** và chọn một file có sẵn trong `test_videos`.
2. Để video chạy độc lập, bỏ chọn **Ghép Wokwi trực tiếp vào video**. Không cần Wokwi.
3. Bấm **Bắt đầu**; dùng **Dừng** trước khi đổi video hoặc nguồn.

Video được phân tích theo từng frame và có thể chạy chậm hơn thời gian thực. Video độc lập không có dữ liệu cảm biến, nên không thể xác nhận ngã theo hai nguồn.

## Dùng webcam và cảm biến Wokwi

1. Cài extension **PlatformIO IDE** và **Wokwi Simulator** trong VS Code.
2. Mở đúng thư mục `fallDetection_1`, chạy **PlatformIO: Build** và đợi build thành công.
3. Chạy **Wokwi: Start Simulator** từ Command Palette. Cấu hình mô phỏng dùng RFC2217 ở cổng 4000.
4. Chạy GUI bằng lệnh ở trên, chọn **Webcam**, rồi bấm **Bắt đầu**. Cho phép camera trong Windows nếu được hỏi.

Để xem lỗi khởi chạy, chạy GUI từ terminal thay vì nhấp đúp `run_app.bat`. Chỉ nên có một ứng dụng/reader kết nối Wokwi tại một thời điểm.

## Chạy chế độ console

```powershell
.\venv\Scripts\python.exe -X utf8 python_app/main.py --source webcam
```

Nhấn `q` trong cửa sổ hình ảnh để thoát. Xem [`../README.md`](../README.md) và [`../SETUP_TEAM.md`](../SETUP_TEAM.md) để biết chi tiết cài đặt, xử lý lỗi, dữ liệu và các chế độ demo.
