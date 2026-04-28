# Bài 3: Danh sách sinh viên (Firestore Data Model)

## Mô tả
Ứng dụng quản lý danh sách sinh viên đơn giản với các chức năng:
- Hiển thị danh sách sinh viên từ Firestore
- Thêm sinh viên mới
- Xóa sinh viên
- Dữ liệu được lưu trữ trong Firestore

## Cấu trúc Dự án
```
lib/
├── main.dart
├── firebase_options.dart
├── models/
│   └── student.dart
├── services/
│   └── firestore_service.dart
├── controllers/
│   └── student_controller.dart
├── views/
│   ├── home_screen.dart
│   └── add_student_screen.dart
├── widgets/
│   └── student_card.dart
└── utils/
```

## Cài đặt Dependencies
```bash
flutter pub get
```

## Cấu hình Firebase
1. Tạo project trên [Firebase Console](https://console.firebase.google.com/)
2. Tạo Firestore Database
3. Cập nhật file `lib/firebase_options.dart` với thông tin Firebase của bạn:
   - API Key
   - App ID
   - Messaging Sender ID
   - Project ID
   - Auth Domain
   - Storage Bucket

## Cấu trúc Dữ liệu Firestore
Collection: `students`
```
{
  name: string,
  age: number,
  major: string
}
```

## Chạy Ứng dụng

### Trên Web (Edge)
```bash
flutter run -d web
```

### Trên Các Nền tảng Khác
```bash
flutter run
```

## Chức năng Chính
- **Hiển thị Danh sách**: Thực time cập nhật danh sách sinh viên từ Firestore
- **Thêm Sinh viên**: Mở form để nhập tên, tuổi, chuyên ngành
- **Xóa Sinh viên**: Xóa sinh viên khỏi danh sách và Firestore
- **MSSV**: 6451071032 được hiển thị trên giao diện

## Công nghệ Sử dụng
- Flutter
- Firebase
- Cloud Firestore
- Provider (State Management)
