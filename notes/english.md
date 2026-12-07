# 英语高频词 · 第 1 周（2026-12-06）

编程英语不是文学，是**指令语言**。反复出现的词只有两三百个，都是短词、意思直白。看懂它们不靠词汇量，靠**知道这个词在屏幕上管哪件事**。

**读音栏说明**：斜杠里是国际音标，大写字母标重音位置；后面是中文近似音，只作第一次开口的拐杖，熟悉后按音标读，别长期靠谐音。

## 先记住读报错的方法

报错从来不是一句话，是**三段**。按这个顺序读，就算不认识词也能定位：

| 段 | 长什么样 | 回答什么 |
|---|---|---|
| ① 在哪 | `File ".../hello.py", line 1` | 哪个文件、第几行 |
| ② 现场 | 出错那行的原文（注意前面的空格） | 当时在跑什么 |
| ③ 原因 | `IndentationError: unexpected indent` | 什么类型的错、为什么 |

---

## A 组 · 东西在哪（4 个）

| 单词 | 读音 | 意思 | 应用 |
|---|---|---|---|
| `directory` | /dəˈREK-tə-ri/　迪-**瑞克**-特瑞 | 目录、文件夹 | `No such file or directory` 里的 directory 就是"目录" |
| `path` | /pæθ/　帕θ（θ 咬舌的"斯"） | 路径 | `Enter interpreter path...` 让你手填完整路径 |
| `folder` | /ˈFOHL-dər/　**否**-德 | 文件夹 | 菜单 `Open Folder`；内部字段 `folderUri` |
| `temporary` | /ˈTEM-pə-re-ri/　**坦**-泼-瑞瑞 | 临时的 | `/tmp` 就是它的缩写，重启即清空 |

## B 组 · 版本与同步（10 个）

**这组全部是很朴素的比喻，不是专业术语。** 觉得难，是因为中文教程把它们翻成了"提交""分支"这类抽象词，反而丢了比喻。

| 单词 | 读音 | 意思 | 应用 |
|---|---|---|---|
| `repository` | /rɪˈPAH-zə-tor-i/　瑞-**帕**-泽-托瑞 | 仓库 | `Create a new repository`；口语缩写成 `repo` |
| `commit` | /kəˈMɪT/　肯-**密特** | 提交、存档 | `git commit -m "说明"` |
| `clone` | /kloʊn/　克-**龙** | 克隆、整份复制 | `git clone git@github.com:...` |
| `push` | /pʊʃ/　普-**许** | 推、上传 | `git push`；失败时报 `rejected` |
| `pull` | /pʊl/　普-**尔** | 拉、同步下来 | `git pull` 把云端新存档拉回本地 |
| `remote` | /rɪˈMOHT/　瑞-**莫特** | 远的、远端 | `git remote -v` 打出 `origin` |
| `origin` | /ˈOR-ə-jin/　**欧**-瑞-金 | 原点、来源 | `git remote add origin ...` 给云端起名 |
| `branch` | /bræntʃ/　布**兰**奇 | 树枝、分支 | `* [new branch]  main -> main` |
| `main` | /meɪn/　**曼** | 主线、主干 | `branch 'main' set up to track ...` |
| `HEAD` | /hɛd/　**赫**德 | 头、当前位置 | `HEAD -> main` 意思是"当前站在 main 上" |

## C 组 · 报错里反复出现的 6 个

| 单词 | 读音 | 意思 | 应用 |
|---|---|---|---|
| `error` | /ˈER-ər/　**艾**-若 | 错误（程序停下了） | `SyntaxError`、`IndentationError` 都是它的后缀 |
| `warning` | /ˈWOR-ning/　**沃**-宁 | 警告（继续跑但有隐患） | `WARN  有 1 个文件还没提交`，不影响运行 |
| `invalid` | /ɪnˈVÆ-lɪd/　因-**外**-利德 | 无效的 | `SyntaxError: invalid syntax` = 语法无效 |
| `unexpected` | /ˌʌn-ɪk-ˈSPEK-tɪd/　安-伊克斯-**派克**-提德 | 意外的、没想到的 | `unexpected indent` = 多出来的缩进 |
| `indent` | /ɪnˈDENT/　因-**登特** | 缩进 | `IndentationError` 是它的名词形式 |
| `permission` / `denied` | /pər-ˈMISH-ən/ /dɪ-ˈNAID/　泼-**米**神 / 迪-**奈德** | 许可 / 被拒绝 | `Permission denied (publickey)` = 密钥对不上 |
| `No such file or directory` | — | 无此文件或目录 | 真的没有。第一反应看提示符站在哪个目录 |

## D 组 · 界面上的 5 个（看熟就行）

| 单词 | 读音 | 意思 | 应用 |
|---|---|---|---|
| `terminal` | /ˈTƏR-mə-nəl/　**特**-米-诺 | 终端 | 菜单 `View → Terminal`；`Cmd + 反引号` 打开 |
| `settings` | /ˈSET-ingz/　**塞**-亭斯 | 设置 | `Cmd + ,` 打开；`settings.json` 是配置文件 |
| `extension` | /ɪk-ˈSTEN-shən/　伊克斯-**滕**神 | 扩展 | `--install-extension ms-python.python` |
| `interpreter` | /ɪn-ˈTƏR-prə-tər/　因-**特**-普瑞特 | 解释器 | `Python: Select Interpreter` 选哪个 Python 来跑 |
| `reload` | /ˌri-ˈLOHD/　瑞-**楼**德 | 重新加载 | `Developer: Reload Window` 刷新整个窗口 |

---

## 三个读音规律（省力用）

1. **`-tion` / `-sion` 词尾读"神 / 申"**：`extension`、`permission`、`indentation`、`repository`。这个词尾在技术文档里出现频率最高。
2. **`-er` / `-or` 词尾读"呃 / 若"，很轻**，不要读成"儿"：`error`、`folder`、`interpreter`、`remote`。
3. **重音几乎都在倒数第三个音节**（`REPos…`、`inTERPreter`、`unexPECted`）。读的时候把那个音节拖长、抬高，别人就能听懂。

---

## 7 天记法（每天 10 分钟）

1. **第 1–2 天**：只过 B 组 10 个。每个词做一件事——**在终端里敲一次，看它出现的原话**。比如 `git remote -v` 会打出 `origin`。词和场景绑在一起才认得住。
2. **第 3 天**：过 A、C 组，正着念（看到词说中文）。
3. **第 4–6 天**：每天跑一次 `bash check_local.sh`，**把 8 行输出逐行翻译成中文**。里面含 12 个本周的词，是最省力的复习材料。
4. **第 7 天**：遮住中文，只看词说意思。说不出的圈出来，下周只复习这些。

**核心方法**：把 `check_local.sh` 的输出当教材。它每天都要看，重复次数最多，比任何单词表都有效。

---

## 每周新增

| 周 | 日期 | 词数 | 主题 |
|---|---|---|---|
| 1 | 2026-12-06 | 23 | 终端、git、报错、界面 |
