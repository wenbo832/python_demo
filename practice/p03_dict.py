# 第 1.5 周 · Day3 · dict：一张图 = 一行
# 5 张图，每张一个 dict，装进一个列表

pics = [
    {"name": "IMG_0001.jpg", "width": 1920, "height": 1080, "size_mb": 2.4},
    {"name": "IMG_0002.jpg", "width": 1280, "height": 720,  "size_mb": 1.8},
    {"name": "IMG_0003.jpg", "width": 3000, "height": 2000, "size_mb": 3.1},
    {"name": "IMG_0004.jpg", "width": 1600, "height": 1200, "size_mb": 2.0},
    {"name": "IMG_0005.jpg", "width": 1920, "height": 1080, "size_mb": 3.5},
]

print(len(pics))

for p in pics:
    print(f'{p["name"]} {p["width"]}x{p["height"]} {p["size_mb"]} MB')
