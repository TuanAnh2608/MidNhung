# Giới thiệu về trò chơi

- Ý tưởng: Mô phỏng hệ thống pháo bắn bóng bàn trên không gian 2D. Khẩu pháo đặt cố định ở góc dưới bên trái màn hình, nhiệm vụ của hệ thống là phóng quả bóng bàn vượt qua các chướng ngại vật để rơi trúng vào rổ / bia mục tiêu đặt ở bên phải.

- Cơ chế:
  - Quả bóng tuân theo phương trình chuyển động ném xiên dưới tác động của trọng lực.
  - Quả bóng nếu chạm vào tường sẽ nảy ngược lại theo quy luật phản xạ vật lý với vận tốc giảm dần. (Đương nhiên là sẽ k thể mô phỏng 100% vật lý đc nên là chỉ gần đổi góc đi là đc.)

- Chế độ (Nếu có thể):
  - Manual (Điều khiển tay): Người chơi chủ động căn chỉnh góc nâng nòng pháo, chọn mức vận tốc ban đầu, chọn bản đồ và nút bắn để bắn.
  - Auto: Máy bắn tự động, hệ thống tự động quét góc nâng nòng pháo lên xuống và phóng liên tục mà k cần người chơi thao tác thủ công.

# Các thiết bị ngoại vi sử dụng.

1. Màn hình đồ họa GLCD Nokia 5110 (84 x 48):

- Mục đích: Hiển thị chiến trường chính.
- Chức năng:
  - Vẽ trực quan bệ pháo, nòng pháo xoay theo góc bắn thực tế, tường chắn chướng ngại vật, rổ / bia mục tiêu và mô phỏng chuyển động của quả bóng bàn.

<br>

2. Màn hình LCD 16x2

- Mục đích: Hiển thị trạng thái
- Chức năng:
  - Dòng 1: Chế độ chơi và góc bắn hiện tại (VD: MAN G:45 M:1)
  - Dòng 2: Lực bắn, kết quả phát bắn (LUC:2 TRUNG/TRUOT)

<br>

3. LED 7 đoạn.

- Mục đích: Tính điểm số
- Chức năng:
  - 2 LED trái hiển thị số điểm đạt được.
  - 2 LED phải hiển thị số phát đã bắn.

<br>

4. Bàn phím ma trận 3x3

- Mục đích: Điều khiển chiến thuật, thông số bắn.
- Chức năng:
  - Phím 1, 2, 3: Chọn 3 mức lực bắn tương ứng với vận tốc ban đầu v<sub>0</sub>
  - Phím 4, 5, 6: Chọn 3 bản đồ (Map 1: Bia tĩnh, Map 2: Có tường chắn ở giữa, Map 3: Bia di chuyển lên xuống)
  - Phím 7: Chuyển đổi qua lại Manual và Auto
  - Phím 9: Reset điểm, số lượt bắn
  - Phím 8: DỰ PHÒNG (KHÔNG DÙNG)

<br>

5. Nút bấm BT1, BT2, BT3

- Mục đích: Thao tác trong khi chơi
- Chức năng:
  - BT1 để bắn
  - BT2 để tăng góc nâng của pháo
  - BT3 giảm góc pháo

<br>

6. Rơ-le, LED 3 màu

- Mục đích: Hiệu ứng âm thanh & hình ảnh :)
- Chức năng:
  - Đóng / ngắt Rơ-le mỗi lần ấn bắn mô phỏng âm thanh bắn
  - LED xanh dương: Sẵn sàng bắn
  - LED xanh lá: Bóng rơi trúng mục tiêu
  - LED đỏ: Bắn trượt.

# Về logic hoạt động cơ bản

```
[NGẮT TIMER0 - 2ms] ──► led7_scan_once(digit_idx) (Chạy ngầm độc lập)
│ (Mỗi 10 lần ngắt = 20ms)
▼ (Bật cờ tick_flag = 1, giảm state_timer & relay_timer)

[main()] (Vòng lặp chính)
├── system_init() ──► Gọi: input_init(), feedback_init(), glcd_ui_init()
├── game_reset() ──► Gọi: map_load(1), rgb_set_state(0), lcd_update_status(), glcd_render_frame()
│
└── Trong while(1) khi tick_flag == 1:
├── 1. input_update() ──► Gọi: keypad_scan() ──► Ghi ra: btn_event, key_event
├── 2. handle_keypad() ──► Đọc key_event ──► Gọi: map_load() hoặc game_reset()
│
├── 3. Máy trạng thái (game_state):
│ ├── [ST_AIM]:
│ │ ├── Gọi: physics_update_target() (nếu Map 3)
│ │ ├── Nếu Manual: đọc btn_event ──► Gọi: physics_set_angle() hoặc trigger_fire()
│ │ └── Nếu Auto: Gọi: auto_step() ──► Tự gọi: physics_set_angle() & trigger_fire()
│ │ └── trigger_fire() ──► Gọi: physics_launch_ball(), bật RELAY1
│ │
│ ├── [ST_FLY]:
│ │ ├── Gọi: physics_update_target() & physics_update_ball()
│ │ └── Gọi: physics_check_collision()
│ │ └── Nếu Trúng/Trượt ──► Gọi: rgb_set_state(1 hoặc 2), chuyển ST_RESULT
│ │
│ └── [ST_RESULT]:
│ └── Chờ state_timer == 0 ──► Gọi: rgb_set_state(0), quay về ST_AIM
│
└── 4. Cập nhật hiển thị:
├── Nếu lcd_dirty == 1 ──► Gọi: lcd_update_status()
└── Gọi: glcd_render_frame()
```

# Phân chia nhiệm vụ

- NV1: Code nhóm 3, main, công thức ném xiên, điều kiện xét trúng/trượt để làm báo cáo trong NV4.
- NV2: Code nhóm 1, gom code, check, kiểm tra code 4 người còn lại. Chạy thực tế.
- NV3: Code nhóm 4, Làm slide.
- NV4: Code nhóm 2, Làm báo cáo.
- NV5: Code nhóm 5, Thuyết trình.
