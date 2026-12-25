# Shenlun Essay Grading & Feedback · ScoreLens (`dsh-shenlun-essay-grading-scorelens`)

Grade Shenlun (申论) short answers by scoring points inside DeepSeek Harness:

- Model skill: the model runs the bundled CLI. ScoreLens reads the question, the given materials and the answer on your computer, picks the questions out of a whole exam paper (including text pasted from a web page or PDF), detects the question type and word limit, and checks the format with local rules (word count by answer-sheet cells, numbered points, lead sentence, copying from the materials, title / salutation / signature for official writing). The model extracts scoring points from the materials — each must quote a material paragraph word for word — and marks every point hit, partial or missed with a quote from the answer; ScoreLens checks both quotes and rejects anything it cannot find.
- Output: a Word copy of the answer with comments anchored on the answer text (overall comment with the reference score, missed points and their sources, format problems), plus a Markdown report.
- Weak-point log: every exported grading is recorded locally; see the hit rate by question type, the categories you lose most often and the weekly trend, or export it as CSV.
- Right sidebar: a ScoreLens button on open .docx / .md / .txt files and a "Try Demo" pill.
- `/scorelens answer=<file> materials=<file> question="<question>"` command.

Files are read and written on your computer. Only the materials the question names and your answer go to your model, with names, exam numbers, phone numbers and similar data replaced by tokens. Results are reference scores, not official marking.

https://zhiyuanv.com/scorelens.html

To open it without a file, click “+” in the right sidebar and pick the **ScoreLens** card.
