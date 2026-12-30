# Script Banana — Theme Engine & Theme Studio

Tài liệu cho `SBTheme` (engine) và Theme Studio (UI trong HUD) trong `ScriptBanana.lua`.

## 1. Cách hoạt động

1. Sau các polyfill, script chèn engine `SBTheme` (tìm dòng `--  SCRIPT BANANA • THEME ENGINE`).
2. Engine đọc `Config.Theme`; nếu có `ScriptBanana/theme.json` thì load và ghi đè `Config.Theme`.
3. Mỗi lần dựng HUD, dòng `local HUD_THEME = SBTheme.Resolve(Config.Theme)` tạo bảng `HUD_THEME` tương thích 100% với bộ khoá cũ (`ChampagneGold`, `DashboardBg`, `DeckBg`, `CardGlow`, `BorderGlass`, `TextPure`, ...) cùng `Glass` và `Blur`.
4. Loader dùng `SBTheme.Palette(Config.Theme)` + `SBTheme.ColorSet` để lấy màu theme.
5. Đổi theme → `SBTheme.ApplyTheme(cfg)`:
   - Chuẩn hoá + lưu `ScriptBanana/theme.json`,
   - Gán `Config.Theme`,
   - `task.defer` gọi `getgenv().ScriptBanana.RebuildHUD()` → `rebuildRuntimeUI()` → dựng lại `createDashboardUI` với bảng màu mới.
6. HUD cũ bị destroy; `ScreenGui.Destroying` ngắt hết connection `InputBegan`/`InputChanged` cũ và đóng Theme Studio cũ.

## 2. File lưu `ScriptBanana/theme.json`

Ví dụ:

```json
{
  "Preset": "Banana Gold",
  "Font": "Fredoka One",
  "Blur": 24,
  "Glass": 0.18,
  "Colors": {
    "Accent": "FFD740",
    "Danger": "FF3B5C"
  }
}
```

- `Preset`: tên preset (xem bên dưới).
- `Font`: một trong 8 font.
- `Blur`: 0–40 (0 = tắt blur dashboard).
- `Glass`: 0–0.5 (độ trong suốt nền dashboard; 0 = đục hoàn toàn, 0.5 = trong nhất).
- `Colors`: chỉ chứa các slot muốn ghi đè lên preset; rỗng `{}` = dùng nguyên preset. Hex 6 ký tự (3 ký tự cũng được tự mở rộng), có/không có `#` đều được.

Muốn reset tay: mở studio bấm **RESET** rồi **APPLY THEME**, hoặc xoá file `ScriptBanana/theme.json`.

## 3. Preset

| # | Tên | Accent | Accent2 | Background | Ghi chú |
|---|---|---|---|---|---|
| 1 | Banana Gold | `FFD740` | `38BDF8` | `0A0D14` | Mặc định, khớp HUD gốc |
| 2 | Midnight Mint | `2DD4BF` | `7DD3FC` | `06141A` | Xanh bạc hà tối |
| 3 | Cyber Purple | `C084FC` | `F472B6` | `0D0618` | Tím neon |
| 4 | Ocean Blue | `3B82F6` | `22D3EE` | `071320` | Xanh đại dương |
| 5 | Sunset Orange | `FB923C` | `F43F5E` | `160B08` | Cam hoàng hôn |
| 6 | Crimson | `F43F5E` | `FB923C` | `16070B` | Đỏ đô |
| 7 | Arctic Light | `2563EB` | `0891B2` | `F4F6FB` | Theme sáng |
| 8 | Discord Blurple | `5865F2` | `57F287` | `1E1F22` | Tông Discord |
| 9 | Mono Chrome | `F4F4F5` | `A1A1AA` | `0A0A0A` | Trắng đen tối giản |

Mỗi preset định nghĩa đủ 12 slot. Sửa/thêm preset tại bảng `SBTheme.Presets` trong `ScriptBanana.lua`.

## 4. Slot màu

| Key | Nhãn hiển thị | Dùng cho |
|---|---|---|
| `Accent` | Accent | Màu chính: tiêu đề, pill, nút Apply, màu webhook mặc định |
| `Accent2` | Accent 2 | Gradient, điểm nhấn phụ |
| `Background` | Background | Nền tổng, loader, preview |
| `Surface` | Surface | Nền panel/deck |
| `Card` | Card Glow | Nền thẻ, track slider |
| `Border` | Border | Viền, stroke |
| `Text` | Text | Chữ chính |
| `TextDim` | Text Dim | Chữ phụ |
| `Success` | Success | Trạng thái thành công, badge ACTIVE |
| `Warning` | Warning | Cảnh báo, Beli |
| `Danger` | Danger | Lỗi, cảnh báo đỏ |
| `Info` | Info / Purple | Fragments, thông tin |

Slot `OnAccent` (màu chữ trên nền Accent) được tự tính theo độ sáng, không cần chỉnh.

## 5. Font

`Fredoka One` (mặc định), `Gotham Bold`, `Gotham Medium`, `Source Sans Bold`, `Luckiest Guy`, `Bangers`, `Code`, `Arcade`.

Font áp cho `FontTitle`, `FontBody`, `FontNumbers` của HUD và chữ nút Apply trong studio.

## 6. Theme Studio

- Mở: nút **THEME** trên header dashboard, hoặc phím **F2** (bấm lại để đóng).
- Thành phần: 9 nút preset, khung preview trực tiếp, 12 chip slot, 3 slider R/G/B, ô hex, nút FONT, slider GLASS / BLUR, nút RESET / CANCEL / APPLY THEME, nút `X`.
- Mọi thay đổi trong studio chỉ là bản nháp (`draft`); HUD chỉ đổi khi bấm **APPLY THEME**.
- Bấm **RESET** đưa bản nháp về Banana Gold mặc định, chưa lưu cho tới khi Apply.
- Khi dashboard thu gọn hoặc HUD bị dựng lại, studio tự đóng và ngắt slider connection.

## 7. Lua API

```lua
local sb = getgenv().ScriptBanana

-- Danh sách preset
print(sb.ThemePresets) -- {"Banana Gold", ...}

-- Đổi preset nhanh (áp dụng preset với Font/Blur/Glass/Colors mặc định)
sb.SetTheme("Midnight Mint")

-- Đổi toàn bộ bằng bảng
sb.SetTheme({
    Preset = "Ocean Blue",
    Font = "Gotham Bold",
    Blur = 30,
    Glass = 0.25,
    Colors = { Accent = "22D3EE", Info = "818CF8" },
})

-- Xem theme hiện tại (bảng đã chuẩn hoá)
local theme = sb.GetTheme()

-- Dựng lại HUD thủ công
sb.RebuildHUD()

-- Dừng auto-farm
sb.Stop()
```

Lưu ý: `SetTheme(string)` áp dụng preset đó với thông số mặc định (`Font = Fredoka One`, `Blur = 24`, `Glass = 0.18`, `Colors = {}`). Muốn giữ font/glass tùy chỉnh, dùng dạng bảng.

Gọi trực tiếp engine (trong cùng file script): `SBTheme` là local, không expose ra `getgenv()`.

## 8. Webhook & màu

- `Config.WebhookColor = "5865F2"` → màu embed cố định.
- Để rỗng → dùng `Accent` của theme hiện tại.
- Màu phải là hex 6 ký tự (tự bỏ `#`), nếu không hợp lệ sẽ quay về màu Accent.

## 9. Thêm preset mới (dev)

Thêm một dòng vào `SBTheme.Presets` gần đầu file:

```lua
{ Name = "My Theme", Colors = { Accent = "FF7AC6", Accent2 = "7C5CFF", Background = "0B0714", Surface = "151024", Card = "1E1833", Border = "352B55", Text = "FFFFFF", TextDim = "A79CC4", Success = "4ADE80", Warning = "FACC15", Danger = "FB7185", Info = "C084FC" } },
```

Preset mới tự động xuất hiện trong lưới Theme Studio, `sb.ThemePresets`, và `sb.SetTheme("My Theme")`. Kiểm tra cú pháp bằng `luau-compile.exe --null ScriptBanana.lua`.
