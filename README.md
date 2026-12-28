# Quan Anh Chess 3D

## 1. Tạo Supabase
1. Vào supabase.com, tạo project (chọn khu vực Singapore).
2. SQL Editor: dán toàn bộ `supabase/schema.sql`, bấm Run (chạy một lần).
3. Settings > API Keys: chép Project URL và **Publishable key** vào `config.js`.
   Không bao giờ đưa khóa **secret** lên GitHub.

## 2. Đưa lên GitHub
1. github.com > New repository `quan-anh-chess`.
2. "uploading an existing file": kéo thả các file và thư mục đã giải nén, rồi Commit.

## 3. Phát hành
- Vercel: Add New > Project > chọn repo > Framework "Other" > Deploy.
  (Gói Hobby miễn phí chỉ dành cho mục đích phi thương mại.)
- Hoặc GitHub Pages: Settings > Pages > Deploy from a branch > main, root.

Sau đó vào Supabase > Authentication > URL Configuration, đặt **Site URL** là địa chỉ web vừa có.

## 4. Email xác nhận
Cài SMTP riêng (Authentication > Emails). Máy gửi mặc định của Supabase bị giới hạn,
phụ huynh bên ngoài sẽ không nhận được thư.

## 5. Kiểm thử (2 máy, 2 email phụ huynh)
- Đăng ký, xác nhận, thêm bé, bật chơi online, chọn bé.
- Máy A tạo phòng, máy B vào phòng, đi vài nước.
- Tài khoản này không xem được hồ sơ bé của tài khoản kia.

## 6. Trước khi mời phụ huynh thật
- Viết Chính sách quyền riêng tư và Điều khoản; nhờ luật sư rà soát theo Luật Bảo vệ dữ liệu
  cá nhân 91/2025/QH15 và Nghị định 356/2025/NĐ-CP.
- Thêm cách quên mật khẩu, xóa cả tài khoản, xuất dữ liệu.
- Máy chủ chưa kiểm tra luật cờ (người rành kỹ thuật có thể gian lận).
- Khóa khu vực phụ huynh chỉ ở giao diện; bé biết mật khẩu hoặc công cụ trình duyệt vẫn vượt được.
- Chưa có đồng hồ, bảng xếp hạng, giải đấu.
