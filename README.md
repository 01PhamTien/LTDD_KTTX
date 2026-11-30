# EventHub – Lập trình di động

Ứng dụng Flutter / Dart trên Android, tái tạo 14 màn hình từ bộ ảnh xuất Figma EventHub. Mỗi màn hình có một nhánh riêng và một commit tiếng Việt; main có 16 commit (1 khởi tạo + 14 triển khai + 1 rà soát mã nguồn).

## Chuẩn bị tài nguyên thiết kế

Bộ ảnh PNG gốc không nằm trong repository. Đặt file ZIP Figma gốc tại thư mục dự án rồi chạy:

```bash
python -m pip install Pillow
python tools/extract_assets.py "Event Booking App- EventHub (Community) (Community).zip"
```

Hoặc giải nén gói assets được cung cấp vào thư mục dự án. Widget ảnh sẽ dùng hình giữ chỗ nếu thiếu file. Không dùng ảnh nguyên màn hình làm giao diện; các hình mockup điện thoại trong onboarding là tài nguyên minh họa có sẵn trong Figma.

## Chạy Android

Cài Flutter SDK (Dart >= 3.3; Flutter hỗ trợ flutter_lints 5), Android Studio, Android SDK, Android Emulator. Trong thư mục repo:

```bash
flutter create --platforms=android --project-name eventhub .
flutter pub get
flutter analyze
flutter test
flutter run
```

Không thêm --overwrite. Có thể dùng flutter build apk --debug sau khi chạy thành công. Chưa có Android SDK/Flutter SDK để kiểm thử tại môi trường tác giả; mã nguồn cần chạy kiểm tra thực tế.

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

Luồng: Splash → Onboarding → Sign in → Home; Sign up và Reset đi qua Verification; Home → Search / Events / Notification / Profile; Search và Events → Event Details. Vé mô phỏng có thể xem qua Events → Booked.

## Phạm vi demo

Dữ liệu sự kiện mẫu theo thiết kế; đăng nhập, OTP, đặt vé, chỉnh sửa hồ sơ và thông báo mô phỏng cục bộ trong bộ nhớ, không có backend, thanh toán thật hoặc OAuth. Các nút Map, thêm sự kiện dùng màn có sẵn để giữ đúng 14 màn hình. Font mặc định Android và icon Flutter gần đúng ảnh tham chiếu; chưa đo độ khớp pixel trên thiết bị.

[Thiết kế Figma](https://www.figma.com/design/DSlYLncWUR6Va3Wg2eDGl8/Event-Booking-App--EventHub--Community---Community-?node-id=696-23686)
