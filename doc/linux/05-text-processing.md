# Linux Text Processing Commands

## Objective

Learn commands used to view, search, filter and manipulate text files.

---

## cat

Display file contents.

```bash
cat file.txt
```

---

## less

View large files page by page.

```bash
less file.txt
```

---

## more

View file page-wise.

```bash
more file.txt
```

---

## head

Display first 10 lines.

```bash
head file.txt
```

---

## tail

Display last 10 lines.

```bash
tail file.txt

tail -f logfile.log
```

---

## grep

Search text.

```bash
grep ERROR logfile.log
```

---

## sort

Sort lines.

```bash
sort file.txt
```

---

## uniq

Remove duplicate lines.

```bash
uniq file.txt
```

---

## wc

Count lines, words and characters.

```bash
wc file.txt
```

---

## awk

Powerful text processing tool.

```bash
awk '{print $1}' file.txt
```

---

## sed

Stream editor.

```bash
sed 's/error/ERROR/g' file.txt
```

---

## Interview Questions

Difference between grep and find?

Difference between awk and sed?

When would you use tail -f?
