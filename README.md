# python_demo

AI 转型练习仓库。第 1 周：环境搭建 + 第一次跑通 Python。

## 环境

| 项目 | 版本 / 路径 |
|---|---|
| 系统 | macOS（Apple Silicon） |
| Python | 3.14.10，`/usr/local/bin/python3.14` |
| 编辑器 | Grok Build（2026-11-30 由 Cursor 更名） |

**注意**：系统自带的 `/usr/bin/python3` 是 3.9.6，**不要用它**。以下所有命令都用 `python3.14`。

## 怎么跑

```bash
git clone git@github.com:wenbo832/python_demo.git
cd python_demo
python3.14 hello.py
```

预期输出：

```
hello, python_demo
这是我第一次做python
飞流直下'三千尺，‘大大大’
写完一段我要换行，
换行换行
hahahah,
hahahhahhah,
hahahahahha
```

## 自检

一条命令检查环境是否完整：

```bash
bash check_local.sh
```

全部通过时输出 `通过 6 项 / 失败 0 项`。

## 目录

```
python_demo/
├── hello.py           # 第一个脚本，练习 print、转义、三引号
├── check_local.sh     # 本地环境自检脚本
└── notes/
    └── w01.md         # 第 1 周记录：三个真实报错原文与修法
```
