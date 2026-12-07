# 第 1.5 周 · 变量与列表
# 例子用图片的元数据，跟你的老本行一样
name = "IMG_0001.jpg"
width=1920
height=1080
size_mb=2.4

print(name)
print(type(name))
print(type(width))
print(type(size_mb))

line=f"{name} 是 {width}x{height},{size_mb} MB"
print(line)

names=["IMG_0001.jpg","IMG_0002.jpg","IMG_0003.jpg",]
size=[2.4,1.8,3.1]
print(len(names))
print(names[0])
print(names[-1])

names.append("IMG_0004.jpg")
size.append(3.3)
print(len(names))

for i in range(len(names)):
    print(names[i],size[i])
