# EventHub – Lập trình di động

Ứng dụng đặt vé sự kiện bằng Flutter và Dart.

[Thiết kế Figma gốc](https://www.figma.com/design/DSlYLncWUR6Va3Wg2eDGl8/Event-Booking-App--EventHub--Community---Community-?node-id=696-23686)

## Chạy thử trên Android

Cài Flutter SDK, Android Studio và Android Emulator, sau đó mở terminal tại thư mục dự án:

```bash
flutter create --platforms=android --project-name eventhub .
flutter pub get
flutter test
flutter run
```

Lệnh flutter create sinh các tệp Android còn thiếu; không dùng --overwrite để giữ mã nguồn đã viết.

## Tiến độ

- 01: Splash Screen – widget Flutter và logo vector dựa trên ảnh Figma 375 × 812. Chưa kiểm thử trên thiết bị.
- 02–14: Chưa triển khai. Điều hướng tự động sẽ được nối khi thêm Onboarding 1.

Mỗi màn hình có một nhánh riêng, tên tiếng Việt không dấu, commit tiếng Việt có dấu. Không dùng ảnh nguyên màn hình làm giao diện. Giữ nguyên nội dung tiếng Anh như thiết kế gốc. Mã nguồn hiện tái tạo gần đúng màu nền và đường nét logo; cần so sánh ảnh chạy thật với ảnh Figma trước khi xác nhận độ khớp.
