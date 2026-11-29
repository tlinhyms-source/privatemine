# SafeMine Assist 2.1.0 (Fabric - Minecraft 1.21.11)

## Tính năng chính
- **Đồng bộ cúp 3x3 (Deterministic Settle Cooldown):** Nhả `attackKey` trong số tick cố định cấu hình được (`aoeSettleCooldownTicks`, mặc định `4` tick) sau mỗi block vỡ để server hoàn tất đồng bộ 8 block xung quanh.
- **Phát hiện Ghost Block / Rollback (`ThreeByThreeSyncGuard`):** Cảnh báo trên Action Bar khi ở chế độ Passive (Multiplayer công khai) và tự ngắt ngay khi ở chế độ Hold-Assist (Single-Player / server riêng được phép).
- **Khóa môi trường nghiêm ngặt (`EnvironmentGuard`):** Không chạy Hold-Assist trên server công khai; không gửi packet tùy biến; không có Mixin.

## Biên dịch
- Trên máy có JDK 21 & Gradle: chạy `gradlew.bat build` (hoặc `build.bat` / `gradle build`), lấy tệp tại `build/libs/safemine-assist-2.1.0.jar`.
- Không cài JDK/Gradle: đẩy lên GitHub và chạy workflow `.github/workflows/build.yml`.

## Gỡ cài đặt / Rollback
- Xóa `safemine-assist-2.1.0.jar` khỏi `.minecraft/mods/` và xóa (hoặc giữ sao lưu) `.minecraft/config/safemine.json`.
