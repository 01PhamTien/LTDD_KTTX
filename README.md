# EventHub – Lập trình di động

Ứng dụng Flutter / Dart, tái tạo 14 màn hình từ bộ ảnh xuất Figma EventHub.

## Quy tắc Git

- `main`: nhánh ổn định, không commit trực tiếp trong quá trình phát triển.
- `dev`: nhánh tích hợp đang dùng để phát triển và kiểm thử.
- Các tính năng mới nên tạo branch từ `dev`, sau đó Pull Request về `dev`.
- Chỉ sau khi kiểm thử mới tạo Pull Request từ `dev` về `main`.

## OTP trong bản demo

Ứng dụng hiện chưa tích hợp backend, SMS gateway hoặc email service. Vì vậy màn Verification dùng OTP cục bộ để có thể trình diễn mà không cần số điện thoại thật:

- Mã OTP demo: `1234`.
- Không có SMS/email nào được gửi.
- Màn hình hiển thị email người dùng nhập ở bước Sign up hoặc Reset Password.
- Nhập đúng `1234` để hoàn tất luồng demo.
- Đây không phải xác thực an toàn và không được dùng cho tài khoản thật.

## Chuẩn bị tài nguyên thiết kế

Bộ ảnh PNG gốc không nằm trong repository. Đặt file ZIP Figma gốc tại thư mục dự án rồi chạy:

```bash
python -m pip install Pillow
python tools/extract_assets.py "Event Booking App- EventHub (Community) (Community).zip"
```

## Chạy trên Chrome

Cài Flutter SDK và Chrome. Trong thư mục repo:

```bash
flutter create --platforms=web .
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

## Chạy trên Android (khi cần)

Cài Android Studio và Android SDK, sau đó chạy:

```bash
flutter create --platforms=android --project-name eventhub .
flutter pub get
flutter run
```

## 14 màn hình

1. Splash Screen
2. Onboarding 1
3. Onboarding 2
4. Onboarding 3
5. Sign in
6. Sign up
7. Verification
8. Resset Password
9. Home
10. Search - White Bar
11. See All Events
12. Event Details
13. Notification
14. My Profile

## Phạm vi demo

Dữ liệu sự kiện mẫu; đăng nhập, OTP, đặt vé, chỉnh sửa hồ sơ và thông báo mô phỏng cục bộ. Chưa có backend, thanh toán thật hoặc OAuth.

[Thiết kế Figma](https://www.figma.com/design/DSlYLncWUR6Va3Wg2eDGl8/Event-Booking-App--EventHub--Community---Community-?node-id=696-23686)
