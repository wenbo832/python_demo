# 第 1.5 周 Day2 · if 判断
names = ["IMG_0001.jpg","IMG_0002","IMG_0003.jpg","IMG_0004.jpg","IMG_0005.jpg"]
sizes = [2.4, 1.8, 3.1, 3.3,3.5]

print("大于 2 MB 的图：")

for i in range(len(names)):
    if sizes[i]>2.0:
        print(names[i],sizes[i])
 
big=0
for i in range(len(names)):
    if sizes[i]>2.0:
        big=big+1

print(f"共 {big} 张大于 2 MB")
