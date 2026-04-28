# Bài 6: Danh sách sản phẩm (Querying Data)

## Mô tả
Ứng dụng hiển thị danh sách sản phẩm với chức năng lọc theo danh mục và sắp xếp theo giá:
- Hiển thị sản phẩm từ Firestore
- Lọc sản phẩm theo danh mục
- Sắp xếp theo giá (tăng/giảm) hoặc theo tên
- Hiển thị tối đa 5 sản phẩm (limit query)
- Cập nhật thực time khi chọn filter

## Cấu trúc Dự án
```
lib/
├── main.dart
├── firebase_options.dart
├── models/
│   └── product.dart
├── services/
│   └── firestore_service.dart
├── controllers/
│   └── product_controller.dart
├── views/
│   └── home_screen.dart
├── widgets/
│   └── product_card.dart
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
Collection: `products`
```
{
  name: string,
  category: string,
  price: number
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
- **Hiển thị Danh sách**: Thực time cập nhật danh sách sản phẩm từ Firestore
- **Lọc theo Danh mục**: DropdownButton để chọn danh mục
- **Sắp xếp**: 
  - Theo tên (Name)
  - Theo giá tăng (Price ↑)
  - Theo giá giảm (Price ↓)
- **Limit Query**: Hiển thị tối đa 5 sản phẩm
- **MSSV**: 6451071032 được hiển thị trên giao diện

## Công nghệ Sử dụng
- Flutter
- Firebase
- Cloud Firestore
- Provider (State Management)
- Firestore Query (where, orderBy, limit)
