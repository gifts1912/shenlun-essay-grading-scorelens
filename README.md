# Shenlun Essay Grading & Feedback · ScoreLens

Shenlun essay grading: extract scoring points from the given materials with sources, mark each hit, partial or missed, check word count and structure, comment in Word, and log lost points locally. Reference scoring for civil service exams.

## Features

- Extract scoring points from the given materials, each quoting its source passage word for word
- Mark every scoring point in your answer as hit, partial or missed
- Check word count, numbering and structure by question type, with comments written into your Word answer
- Keep a running log of missed points to show your weak question types
- Files are read and annotated on your computer; only the named materials and your answer reach your model, with personal details masked

# 申论批改与采分点分析 · ScoreLens

按采分点批改申论小题：从给定资料抽出采分点并标出处，逐条判断你的作答是命中、部分命中还是遗漏，检查字数、分条和结构，批注写回 Word，没拿全分的采分点记进本机的失分档案。结果为参考评分：采分点由你正在用的模型从材料里抽取，和官方参考答案、阅卷细则可能有出入。

## 能做什么

- **读题和格式检查（本机规则，不经模型）**：从题干判断题型（归纳概括、综合分析、提出对策、贯彻执行、文章写作）、字数要求（不超过 X 字、X～Y 字、X 字左右）、分值和点名的资料。检查字数（按答题纸格子算、含标点，是估算）、要求“有条理”时有没有分条、序号是否连续、概括题有没有总括句、单条是不是太长、和材料整句相同的比例；公文题（倡议书、讲话稿、公开信等）看标题、称谓、落款。
- **抽采分点并标出处**：模型从题干点名的资料里抽采分点，每条都要逐字引用一段材料。ScoreLens 核对每条引文：在材料里找不到的、点里出现材料那段没有的数字的、和别的采分点引同一句的，退回并写明原因。
- **逐条判命中**：命中和部分命中都要逐字引用你的作答，ScoreLens 找不到就退回；判“遗漏”但作答里有字面很接近的句子时，提醒复核。采分点没写分值时按满分平均分配（取到 0.5 分，除不尽的余数补给前面几条，总和等于满分），命中得全分、部分命中得一半，算出参考得分。大作文只核对主要观点有没有写到，不出分。
- **输出**：
  - Word：在作答旁边生成 `<作答名>-ScoreLens批注.docx`。每个命中或部分命中的采分点是一条批注（作者 ScoreLens），锚在作答里对应的那段原文上，写着采分点、分值和材料出处；第一段的批注是总评：参考得分、遗漏的采分点及材料出处、格式问题。原有的批注和修订保留。写完回读核对：正文文字不变，文件的其他部分逐字节不变。作答是 .txt、.md 或粘贴的文字时，新建一份 Word（题目 + 作答）再写批注。
  - 另附 `<作答名>-ScoreLens报告.md`：格式检查、采分点表（出处、结论、作答原文）、要补的地方。原文件不会被覆盖。
- **失分档案**：每次导出都记在本机，按题型看命中率（最弱的在前）、最常丢分的采分点类别（问题、原因、对策……）、最近 8 周的命中率趋势和常见格式问题；可导出 CSV（Excel、WPS 直接打开）。

支持 .docx、.md、.txt（UTF-8 或 GBK）和粘贴的文字。旧版 .doc / .wps 请先另存为 .docx；PDF 请先转成 .docx 或复制文字。

## 隐私

文件在本机解析，批注在本机写。交给模型的只有题干点名的那几则资料和你的作答；交出去之前，带“考生、联系人、姓名”等标签的姓名、准考证号、手机号、身份证号、邮箱会换成〔姓名1〕〔准考证1〕这样的代号，导出时换回原文。批改记录存在本机 `~/.scorelens/sessions/`（最多 50 份），失分档案在 `~/.scorelens/ledger.jsonl`。ScoreLens 本身不调用任何模型。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| Cursor、Claude Code、Codex | `node dist/bin/scorelens.cjs install` 登记 MCP 服务，对模型说“按采分点批改一下这道题”。工具：`start_grading`、`get_materials`、`submit_scoring_points`、`submit_judgments`、`export_graded_answer`、`get_grading_status`、`show_weak_points`、`open_scorelens_panel` |
| DeepSeek Harness | 插件包 `dsh-shenlun-essay-grading-scorelens`：模型技能、打开 .docx/.md/.txt 时右侧栏的 ScoreLens 按钮、“体验示例”、`/scorelens answer=<作答> materials=<材料> question="<题目>"` 指令 |
| 本机页面 | `scorelens serve`：填题目、选或粘贴材料和作答开始批改，看格式检查、采分点和出处、作答里命中的片段高亮，下载批注版和报告，看失分档案和趋势；“一键示例”用的是随包的虚构材料 |
| 命令行 | 见下 |

```sh
scorelens start --question "<题目>" --materials 材料.docx --answer 作答.docx --json   # 读题、格式检查、交出材料（粘贴用 --materials-text / --answer-text）
scorelens points --session <编号> --points points.json --json        # 交采分点，逐字核对引文（- 表示从标准输入读）
scorelens judge --session <编号> --judgments judgments.json --json   # 交判定（可带 comments），核对作答引文
scorelens export --session <编号> [--out 路径.docx] --json           # 写批注版和报告并回读；不写 --out 就放在作答旁边
scorelens status --session <编号>                                    # 进度和还要交什么
scorelens ledger [--csv 档案.csv]                                    # 失分档案
scorelens demo                                                       # 用虚构示例跑一遍
scorelens list                                                       # 最近的记录
```

采分点格式：`{"id":"P1","point":"菜价偏高","quote":"<材料原文>","source":"M001","category":"问题","score":2}`。
判定格式：`{"point":"P1","verdict":"hit","quote":"<作答原文>"}`，`verdict` 是 `hit` / `partial` / `missed`；点评：`{"quote":"<作答原文>","comment":"..."}`。`judge` 的文件写成 `{"judgments":[判定…],"comments":[点评…]}`，或者一个数组把判定和点评放在一起（没有 `point`、有 `comment` 的项按点评收）。

## 局限

- 采分点是模型从材料里抽的，可能和官方参考答案不同；插件只保证引文是真的，不保证抽得全、判得准。
- 字数是按格子估算（含标点），和实际答题纸可能有几个字的出入；格式规则来自常见的备考经验，不是官方阅卷细则。
- 不内置真题和参考答案，材料和题目请自备；不预测考试分数，大作文不打分。
- 文本框、脚注、页眉页脚里的文字不读。

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-shenlun-essay-grading-scorelens
```

### Claude Code, Codex and Cursor

```bash
npx -y shenlun-essay-grading-scorelens-mcp@latest install
```

The same program also runs as `scorelens mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/scorelens.html

```bash
scorelens --help
```
