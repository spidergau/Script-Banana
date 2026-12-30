# Changelog

## v1.0.0 — Script Banana

Bản fork đầu tiên mang thương hiệu **Script Banana** từ bộ source cộng đồng đầy đủ.

### Thương hiệu

- Đổi toàn bộ chuỗi/hiển thị sang Script Banana: loader, tiêu đề dashboard, HUD pill, badge, webhook (username, author, footer), thông báo lỗi.
- Đổi định danh nội bộ: `ScriptBanana_HUD`, `ScriptBananaBlur`, `ScriptBananaLoader`, `ScriptBananaBlockAcc`, `scriptBananaAnchor`, `ScriptBananaStats`, `__SCRIPTBANANA_SCRIPT_ROUTE`, ...
- Thư mục lưu trữ đổi sang `ScriptBanana/` (theme + file phiên `.tdif-*`, `BlockAcc/`).
- HUD pill mở rộng nhẹ để vừa nhãn `Script Banana` trên cả desktop và mobile.

### Thêm mới

- **Theme Engine `SBTheme`**:
  - 9 preset màu, 12 slot màu, 8 font, Glass, Blur.
  - Lưu/đọc `ScriptBanana/theme.json` qua `writefile`/`readfile` + `HttpService:JSONEncode/Decode`.
  - `SBTheme.Resolve(Config.Theme)` trả về đúng bộ khoá `HUD_THEME` cũ nên toàn bộ HUD tự động đổi màu/font.
  - `SBTheme.ApplyTheme` lưu theme, cập nhật `Config.Theme`, rồi dựng lại HUD bất đồng bộ an toàn.
- **Theme Studio** trong HUD:
  - Mở bằng nút `THEME` ở header dashboard hoặc phím `F2`.
  - Lưới 9 preset, 12 chip slot màu, 3 thanh trượt R/G/B, ô hex, nút đổi font, slider Glass (0–50) và Blur (0–40), khung preview trực tiếp, nút RESET / CANCEL / APPLY THEME.
  - Tự co theo kích thước viewport; dọn sạch connection và GUI khi đóng.
- **Session Stats**:
  - `genv.ScriptBananaStats` lưu theo JobId: mốc Level/Beli/Fragments lúc bắt đầu, thời điểm bắt đầu, mức tăng hiện tại.
  - Thẻ Level / Beli / Fragments có thêm dòng delta `+N Lv`, `+$X`, `+N` (định dạng gọn K/M/B/T).
- **Webhook Discord**:
  - Màu embed lấy từ `Config.WebhookColor` (hex) hoặc màu Accent của theme hiện tại.
  - Thêm field `Session Stats`: thời gian phiên, mức tăng Level/Beli/Fragments và tốc độ mỗi giờ.
- **API `getgenv().ScriptBanana`**: `Version`, `SetTheme`, `GetTheme`, `ThemePresets`, `RebuildHUD`, `GetStats`, `Stop`.
- **Loader**: màu sắc lấy từ theme hiện tại, nhãn "B" + "PREMIUM EDITION / V1.0", trạng thái khởi tạo mới.

### Sửa lỗi & ổn định

- Thêm `Config.TweenFast = false` (trước đây được tham chiếu nhưng chưa khai báo mặc định).
- Thêm `Config.WebhookColor = ""`.
- HUD rebuild qua `rebuildRuntimeUI`: dùng `pcall`, ghi log nếu lỗi, cập nhật `ScriptBanana.HUD` và `ScriptBanana.RebuildHUD`.
- Đóng Theme Studio khi dashboard thu gọn hoặc khi ScreenGui cũ bị huỷ.
- Ngắt toàn bộ connection `UserInputService.InputBegan` / `InputChanged` của HUD cũ trước khi dựng HUD mới (tránh nhân đôi phím tắt sau mỗi lần đổi theme).
- Bổ sung `formatCompact` và `formatDuration` phục vụ delta và webhook.

### Giữ nguyên

- Toàn bộ logic auto-farm gốc: 19 module FunctionsHandler, 44 RegisterMethod, quest/boss/raid/puzzle/farm, FPS boost, block account, webhook code fetch từ wiki fandom.
- Không xoá bất kỳ nhánh code ổn định nào.
