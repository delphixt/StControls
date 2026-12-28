#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""生成 24x24 16色 BMP 文件，供 brcc32 编译成组件图标资源。

生成五个 BMP：clock.bmp(时钟)、edit.bmp(可编辑标签)、date.bmp(日历)、week.bmp(星期) 和 toast.bmp(消息气泡)。
"""
import struct, math

SIZE = 24
PAL = [
    (0xF5, 0xF7, 0xFB), (0x2F, 0x6F, 0xED), (0xFF, 0xFF, 0xFF),
    (0x1E, 0x29, 0x3B), (0xD7, 0xE8, 0xFF), (0x12, 0x3A, 0xB3),
    (0xFF, 0x8A, 0x00), (0xE8, 0xF0, 0xFF), (0x8A, 0x94, 0xA6),
    (0x1F, 0x29, 0x37), (0x00, 0x00, 0x00), (0xC0, 0xC8, 0xD4),
    (0x00, 0x00, 0x00), (0x00, 0x00, 0x00), (0x00, 0x00, 0x00),
    (0x00, 0x00, 0x00),
]

def clock(x, y):
    cx, cy, r = 12.0, 12.0, 10.0
    d = math.hypot(x - cx, y - cy)
    idx = 0
    if d <= r:
        idx = 1 if d >= r - 1.3 else 7
    for (ax, ay) in [(12, 4), (20, 12), (12, 20), (4, 12)]:
        if math.hypot(x - ax, y - ay) <= 1.3:
            idx = 6
    if d <= r:
        if (x - 12) == 0 and 3 <= y <= 12:
            idx = 2
        if (y - 12) == 0 and 12 <= x <= 19:
            idx = 2
    if math.hypot(x - 12, y - 12) <= 1.2:
        idx = 2
    if 20 <= y <= 22 and 5 <= x <= 18:
        idx = 1
    if (y == 21) and (x in (11, 12, 15, 16)):
        idx = 2
    return idx

def edit(x, y):
    idx = 0
    if 3 <= x <= 20 and 4 <= y <= 20:
        idx = 7
    if ((x == 3 or x == 20) and 6 <= y <= 18) or ((y == 4 or y == 20) and 5 <= x <= 18):
        idx = 1
    if (5 <= x <= 17) and y in (8, 12, 16):
        idx = 5
    if 15 <= x <= 21 and 1 <= y <= 6:
        idx = 6
    if (x == 20) and (2 <= y <= 5):
        idx = 3
    return idx

def date(x, y):
    idx = 0
    # 页面主体（白底）
    if 3 <= x <= 20 and 5 <= y <= 21:
        idx = 2
    # 外框
    if ((x in (3, 20) and 5 <= y <= 21) or (y in (5, 21) and 3 <= x <= 20)):
        idx = 1
    # 顶部蓝色标题栏
    if 4 <= x <= 19 and 6 <= y <= 9:
        idx = 1
    # 装订环
    if x in (7, 16) and 2 <= y <= 5:
        idx = 3
    if x in (7, 16) and y == 2:
        idx = 6
    # 圆角（去掉四角）
    if (x, y) in ((3, 5), (20, 5), (3, 21), (20, 21)):
        idx = 0
    # 日期格子（两行）
    for (cx, cy) in [(6, 12), (10, 12), (14, 12), (18, 12),
                     (6, 16), (10, 16), (14, 16), (18, 16)]:
        if cx <= x <= cx + 1 and cy <= y <= cy + 1:
            idx = 5
    # 高亮“今天”
    if 14 <= x <= 15 and 16 <= y <= 17:
        idx = 6
    return idx

def week(x, y):
    """星期图标：顶部蓝色栏 + 一排 7 个日期格（周日橙色高亮），四角圆角。"""
    idx = 0
    # 卡片主体（白底）
    if 2 <= x <= 21 and 4 <= y <= 20:
        idx = 2
    # 外框
    if ((x in (2, 21) and 4 <= y <= 20) or (y in (4, 20) and 2 <= x <= 21)):
        idx = 1
    # 圆角
    if (x, y) in ((2, 4), (21, 4), (2, 20), (21, 20)):
        idx = 0
    # 顶部蓝色标题栏
    if 3 <= x <= 20 and 5 <= y <= 8:
        idx = 1
    # 装订环
    if x in (6, 17) and 2 <= y <= 5:
        idx = 3
    # 一排 7 个格子（周一..周日），周日用橙色标出
    for i, bx in enumerate((4, 6, 8, 10, 12, 14, 16)):
        if bx <= x <= bx + 1 and 11 <= y <= 16:
            idx = 6 if i == 6 else 5
    return idx

def toast(x, y):
    """消息通知图标：蓝色圆角气泡 + 橙色/白色文本线 + 左下角气泡尾。"""
    idx = 0
    # 气泡主体
    if 2 <= x <= 21 and 4 <= y <= 17:
        idx = 1
    # 圆角
    if (x, y) in ((2, 4), (21, 4), (2, 17), (21, 17)):
        idx = 0
    # 左下角气泡尾
    if y == 18 and 5 <= x <= 8:
        idx = 1
    if y == 19 and 5 <= x <= 7:
        idx = 1
    if y == 20 and 5 <= x <= 6:
        idx = 1
    # 文本线：第一行橙色强调，其余白色
    if y == 8 and 5 <= x <= 17:
        idx = 6
    if y == 11 and 5 <= x <= 15:
        idx = 2
    if y == 14 and 5 <= x <= 12:
        idx = 2
    return idx


def make_bmp(path, drawer):
    pixels = [[drawer(x, y) for x in range(SIZE)] for y in range(SIZE)]
    row_size = ((4 * SIZE + 31) // 32) * 4   # 16色 4bpp，每行字节
    # BITMAPFILEHEADER (14)
    bfType = 0x4D42
    bfOffBits = 14 + 40 + 16 * 4
    pixel_bytes = row_size * SIZE
    bfSize = bfOffBits + pixel_bytes
    fileheader = struct.pack('<HIHHI', bfType, bfSize, 0, 0, bfOffBits)
    # BITMAPINFOHEADER (40)
    biSize = 40
    biWidth = SIZE
    biHeight = SIZE
    biPlanes = 1
    biBitCount = 4
    biCompression = 0
    biSizeImage = pixel_bytes
    biXPels = 0
    biYPels = 0
    biClrUsed = 16
    biClrImp = 0
    info = struct.pack('<IiiHHIIiiII', biSize, biWidth, biHeight, biPlanes,
                       biBitCount, biCompression, biSizeImage, biXPels, biYPels,
                       biClrUsed, biClrImp)
    pal = b''
    for (r, g, b) in PAL:
        pal += struct.pack('<BBBB', b, g, r, 0)
    # 像素：自底向上
    data = b''
    for y in range(SIZE - 1, -1, -1):
        row = bytearray()
        for x in range(0, SIZE, 2):
            hi = pixels[y][x] & 0x0F
            lo = pixels[y][x + 1] & 0x0F
            row.append((hi << 4) | lo)
        while len(row) < row_size:
            row.append(0)
        data += bytes(row)
    with open(path, 'wb') as f:
        f.write(fileheader + info + pal + data)
    print('OK:', path)

make_bmp('clock.bmp', clock)
make_bmp('edit.bmp', edit)
make_bmp('date.bmp', date)
make_bmp('week.bmp', week)
make_bmp('toast.bmp', toast)
