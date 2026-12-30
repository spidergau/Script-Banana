# Script Banana

Blox Fruits auto-farm (Kaitun) mạnh, giao diện dashboard + dynamic island, **Theme Studio** đầy đủ, thống kê phiên chơi theo thời gian thực và webhook Discord.

Đây là bản fork thương hiệu **Script Banana** được nâng cấp từ bộ source cộng đồng đầy đủ (gần như toàn bộ logic farm gốc được giữ nguyên, không xoá code ổn định).

---

## Tiếng Việt

### Có gì trong bản này

- **Thương hiệu Script Banana** toàn bộ: loader, HUD pill, dashboard, webhook, thông báo lỗi, thư mục lưu `ScriptBanana/`.
- **Theme Studio trong game** (nút `THEME` trên dashboard hoặc phím `F2`):
  - 9 preset: Banana Gold (mặc định), Midnight Mint, Cyber Purple, Ocean Blue, Sunset Orange, Crimson, Arctic Light, Discord Blurple, Mono Chrome.
  - 12 slot màu chỉnh riêng: Accent, Accent2, Background, Surface, Card, Border, Text, TextDim, Success, Warning, Danger, Info.
  - Chỉnh màu bằng thanh trượt R/G/B (0–255), xem trước trực tiếp, nút Reset / Cancel / Apply.
  - 8 font: Fredoka One, Gotham Bold, Gotham Medium, Source Sans Bold, Luckiest Guy, Bangers, Code, Arcade.
  - Slider **Glass** (độ trong suốt dashboard, 0–50%) và **Blur** (0–40).
  - Tự lưu vào `ScriptBanana/theme.json`, lần chạy sau tự động áp dụng.
- **Loader được restyle** theo bảng màu theme đang dùng.
- **Session Stats**: thẻ Level / Beli / Fragments hiển thị thêm dòng tăng thêm (`+12 Lv`, `+$1.2M`, `+350`) so với lúc bắt đầu phiên; reset khi đổi server (JobId mới).
- **Webhook Discord nâng cấp**: màu embed tự lấy theo `WebhookColor` hoặc màu Accent của theme, thêm field `Session Stats` (thời gian phiên, tăng Level/Beli/Fragments và tốc độ mỗi giờ).
- **HUD rebuild an toàn**: đổi theme sẽ dựng lại HUD, tự ngắt các connection `UserInputService` cũ, đóng Theme Studio cũ, không rò rỉ bộ nhớ.
- **API công khai** qua `getgenv().ScriptBanana`.
- **Sửa lỗi nhỏ**: bổ sung `Config.TweenFast = false`, `Config.WebhookColor = ""`.

### Cấu trúc repo

```
ScriptBanana/
├── ScriptBanana.lua      # Toàn bộ script (1 file, ~18k dòng, chạy trực tiếp bằng executor)
├── loader.lua            # Loader tải ScriptBanana.lua từ GitHub raw
├── README.md
├── CHANGELOG.md
└── docs/
    └── THEME.md          # Tài liệu chi tiết Theme Engine, JSON, API
```

### Dùng nhanh

Cách 1 — dán thẳng:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/spidergau/Script-Banana/main/ScriptBanana.lua"))()
```

Cách 2 — dùng `loader.lua` (có fallback jsDelivr + raw.githack):

1. `loader.lua` đã điền sẵn `USERNAME = "spidergau"`, `REPO = "Script-Banana"` (fallback nhánh `main`/`master`).
2. Dán `loadstring(game:HttpGet("<raw-url-cua-loader.lua>"))()` vào executor.

### Đưa lên GitHub

```bash
cd ScriptBanana
git init
git add .
git commit -m "Script Banana v1.0.0"
git branch -M main
git remote add origin https://github.com/spidergau/Script-Banana.git
git push -u origin main
```

Sau khi push, đường dẫn raw chính thức (repo phải để **Public**):

```
https://raw.githubusercontent.com/spidergau/Script-Banana/main/ScriptBanana.lua
```

### Theme Studio

- Mở dashboard (phím `RightControl` hoặc `Insert`), bấm **THEME** ở góc phải header; hoặc bấm `F2` ở bất kỳ lúc nào.
- Chọn preset hoặc chọn slot màu rồi kéo R/G/B; đổi font, Glass, Blur.
- **APPLY THEME** lưu + dựng lại HUD ngay; **RESET** về Banana Gold mặc định; **CANCEL** hoặc nút `X` để thoát không lưu.
- File lưu: `ScriptBanana/theme.json` trong thư mục workspace của executor.

### API nhanh

```lua
local sb = getgenv().ScriptBanana
sb.ThemePresets                 -- {"Banana Gold", "Midnight Mint", ...}
sb.SetTheme("Cyber Purple")     -- đổi nhanh theo tên preset
sb.SetTheme({ Preset = "Ocean Blue", Font = "Gotham Bold", Blur = 30, Glass = 0.25, Colors = { Accent = "22D3EE" } })
sb.GetTheme()                   -- bảng theme hiện tại
sb.GetStats()                   -- { JobId, StartedAt, StartLevel, Level, LevelGain, BeliGain, FragmentsGain, ... }
sb.RebuildHUD()                 -- dựng lại HUD
sb.Stop()                       -- dừng auto-farm
```

Chi tiết JSON, slot màu, preset, font: xem [`docs/THEME.md`](docs/THEME.md).

### Config quan trọng (đầu file `ScriptBanana.lua`)

| Key | Mặc định | Ý nghĩa |
|---|---|---|
| `Team` | `"Pirates"` | Team khi vào game |
| `FastTween` | `true` | Hiệu ứng UI nhanh |
| `TweenFast` | `false` | Cờ tương thích bổ sung |
| `AutoHop` / `HopWhenIdle` | `false` | Tự đổi server / đổi khi rảnh |
| `FpsBoost` / `FpsCap` | `true` / `60` | Ép FPS |
| `BlockAcc` | `true` | Chế độ block account |
| `WebhookEnabled` | `false` | Bật gửi webhook Discord |
| `WebhookUrl` | `""` | URL webhook của bạn |
| `WebhookIntervalMinutes` | `5` | Chu kỳ gửi webhook |
| `WebhookColor` | `""` | Mã hex màu embed, rỗng = theo Accent của theme |
| `Theme` | bảng ở trên | Preset, Font, Blur, Glass, Colors |

### Ghi chú kỹ thuật

- Cần executor hỗ trợ `loadstring`, `writefile`/`readfile`/`isfile`/`isfolder`/`makefolder` (để lưu theme) và `request`/`http_request`/`syn.request` (nếu bật webhook).
- Không cần key, không có whitelist.
- Script chỉ gọi mạng tới: API wiki fandom (lấy code), asset Roblox, webhook của bạn (khi bật) và URL GitHub raw của loader.
- File gốc tham khảo không nằm trong repo này.

---

## English

### What's inside

- Fully rebranded **Script Banana** (loader, HUD pill, dashboard, webhook, error notifications, storage folder `ScriptBanana/`).
- **In-game Theme Studio** (`THEME` button on the dashboard or `F2`): 9 presets, 12 editable color slots with live RGB sliders, 8 fonts, Glass (0–50%) and Blur (0–40) sliders, Apply/Reset/Cancel, persisted to `ScriptBanana/theme.json`.
- Loader restyled with the active theme palette.
- **Session stats**: delta labels under Level / Beli / Fragments (`+12 Lv`, `+$1.2M`, `+350`), scoped per server JobId.
- **Richer Discord webhook**: embed color from `WebhookColor` or the active theme Accent, plus a `Session Stats` field with gains and per-hour rates.
- **Safe HUD rebuild** on theme apply: old `UserInputService` connections and Theme Studio are cleaned up on `ScreenGui.Destroying`.
- **Public API** on `getgenv().ScriptBanana`: `SetTheme`, `GetTheme`, `ThemePresets`, `RebuildHUD`, `GetStats`, `Stop`.

### Quick start

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/spidergau/Script-Banana/main/ScriptBanana.lua"))()
```

The bundled `loader.lua` is preconfigured for `spidergau/Script-Banana` (make the repo **Public** first), then run it.

### Push to GitHub

```bash
cd ScriptBanana
git init
git add .
git commit -m "Script Banana v1.0.0"
git branch -M main
git remote add origin https://github.com/spidergau/Script-Banana.git
git push -u origin main
```

Full theme reference: [`docs/THEME.md`](docs/THEME.md).
