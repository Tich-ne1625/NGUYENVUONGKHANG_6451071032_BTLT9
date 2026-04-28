# 📱 Hướng Dẫn Chi Tiết Cấu Hình Firebase

## 1. Tạo Firebase Project

### Bước 1.1: Truy Cập Firebase Console
- Vào https://console.firebase.google.com/
- Đăng nhập với tài khoản Google

### Bước 1.2: Tạo Project Mới
1. Nhấp "Create a project" hoặc "Add project"
2. Nhập tên project (ví dụ: "flutter_app")
3. Chọn quốc gia
4. Chấp nhận điều khoản
5. Nhấp "Create project"

### Bước 1.3: Chờ Project Sẵn Sàng
- Firebase sẽ mất vài phút để thiết lập
- Khi xong, nhấp "Continue"

---

## 2. Tạo Web App

### Bước 2.1: Thêm Web App
1. Tìm "<>" icon (Web app option)
2. Nhập app name (ví dụ: "Flutter Web App")
3. Kiểm tra "Also set up Firebase Hosting"
4. Nhấp "Register app"

### Bước 2.2: Lấy Firebase Config
Bạn sẽ nhận được code như sau:
```javascript
const firebaseConfig = {
  apiKey: "AIzaSyDxxxxxxx...",
  authDomain: "your-project.firebaseapp.com",
  projectId: "your-project",
  storageBucket: "your-project.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abcdef..."
};
```

**Lưu lại những giá trị này!**

---

## 3. Cấu Hình Firestore Database

### Bước 3.1: Tạo Firestore Database
1. Vào "Firestore Database"
2. Nhấp "Create database"
3. Chọn "Start in test mode"
   - ⚠️ Test mode cho phép read/write tự do (chỉ dùng cho development)
4. Chọn vùng (region) gần nhất (ví dụ: asia-southeast1)
5. Nhấp "Create"

### Bước 3.2: Chấp Nhận Firestore Rules
Khi prompt hiện lên, chọn "Start in test mode"

---

## 4. Tạo Collections

### Bước 4.1: Tạo Collection "students"
1. Vào "Firestore Database"
2. Nhấp "+ Start collection"
3. Nhập collection name: `students`
4. Nhấp "Next"
5. Nhập một document ID hoặc để Auto-generate
6. Thêm fields:
   - name: string (ví dụ: "Nguyễn Văn A")
   - age: number (ví dụ: 20)
   - major: string (ví dụ: "Information Technology")
7. Nhấp "Save"

Lặp lại để thêm nhiều sinh viên khác.

### Bước 4.2: Tạo Collection "products"
1. Nhấp "+ Start collection"
2. Nhập collection name: `products`
3. Nhấp "Next"
4. Thêm fields:
   - name: string (ví dụ: "Laptop Dell")
   - category: string (ví dụ: "Electronics")
   - price: number (ví dụ: 999.99)
5. Nhấp "Save"

---

## 5. Cấu Hình Firebase Options

### Bước 5.1: Tìm Giá Trị Config

Lấy các giá trị từ step 2.2 hoặc:
1. Vào Project Settings (bánh răng icon)
2. Chọn "Your apps"
3. Tìm app Web của bạn
4. Sao chép Firebase config

### Bước 5.2: Cập Nhật File firebase_options.dart

**Cho Bài 3:**
```dart
// lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

class DefaultFirebaseOptions {
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDxxxxxxx...', // từ firebaseConfig
    appId: '1:123456789:web:abcdef...', // appId
    messagingSenderId: '123456789', // messagingSenderId
    projectId: 'your-project', // projectId
    authDomain: 'your-project.firebaseapp.com', // authDomain
    storageBucket: 'your-project.appspot.com', // storageBucket
  );

  static FirebaseOptions get currentPlatform {
    return web;
  }
}
```

**Bước 5.3: Làm Tương Tự Cho Bài 6**
- Cập nhật `bai6_products/lib/firebase_options.dart` với cùng config

---

## 6. Cấp Quyền Firestore

### Bước 6.1: Tìm Firestore Rules
1. Vào "Firestore Database"
2. Chọn "Rules" tab

### Bước 6.2: Cập Nhật Rules
Thay đổi thành (chỉ cho development):
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

Nhấp "Publish"

⚠️ **LƯU Ý:** Chỉ dùng rules này cho development. Trong production, cần bảo mật tốt hơn.

---

## 7. Kiểm Tra Cấu Hình

### Bước 7.1: Xác Nhận Collections Có Dữ Liệu
1. Vào "Firestore Database"
2. Kiểm tra xem `students` và `products` collections đã tạo
3. Mỗi collection nên có ít nhất 1-2 documents

### Bước 7.2: Kiểm Tra Rules
1. Chọn "Rules" tab
2. Kiểm tra xem rules đã được publish

---

## 8. Chạy Ứng dụng

### Bước 8.1: Install Dependencies
```bash
cd bai3_students
flutter pub get
```

### Bước 8.2: Chạy
```bash
flutter run -d web
```

### Bước 8.3: Kiểm Tra
- Giao diện phải hiển thị: **MSSV: 6451071032**
- Danh sách sinh viên phải được tải từ Firestore
- Nút "+" phải cho phép thêm sinh viên mới

---

## 9. Troubleshooting

### Vấn đề: "Firebase is not initialized"
**Nguyên nhân:** firebase_options.dart sai
**Giải pháp:** 
- Kiểm tra các giá trị config
- Đảm bảo apiKey không trống

### Vấn đề: "Collection not found"
**Nguyên nhân:** Chưa tạo collection
**Giải pháp:**
- Tạo collection `students` và `products`
- Thêm ít nhất 1 document vào mỗi collection

### Vấn đề: "Permission denied"
**Nguyên nhân:** Firestore rules chưa được cập nhật
**Giải pháp:**
- Cập nhật rules theo step 6.2
- Nhấp "Publish"

### Vấn đề: "Lỗi về web không kết nối"
**Nguyên nhân:** Web config sai hoặc CORS
**Giải pháp:**
- Kiểm tra `authDomain` có đúng format không
- Đảm bảo `webOrigins` trong Firebase config

---

## 10. Các Giá Trị Cần Lấy

| Giá Trị | Nơi Lấy | Ví Dụ |
|---------|----------|-------|
| apiKey | Firebase Config | AIzaSyDxxxxxxx... |
| appId | Firebase Config | 1:123456789:web:abcdef... |
| messagingSenderId | Firebase Config | 123456789 |
| projectId | Firebase Config | your-project |
| authDomain | Firebase Config | your-project.firebaseapp.com |
| storageBucket | Firebase Config | your-project.appspot.com |

---

## 11. Dữ Liệu Mẫu

Tham khảo file SAMPLE_DATA.md để có các ví dụ dữ liệu cụ thể.

---

## 12. Liên Kết Hữu Ích

- Firebase Console: https://console.firebase.google.com/
- Firebase Web Setup: https://firebase.google.com/docs/web/setup
- Firestore: https://firebase.google.com/docs/firestore
- Firebase Rules: https://firebase.google.com/docs/rules

---

**Chúc bạn cấu hình thành công! 🎉**
