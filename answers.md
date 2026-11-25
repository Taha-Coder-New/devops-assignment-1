## Part 3, Task 1
Commands:
```
$ mkdir ~/devops-assignment-1
$ cd ~/devops-assignment-1
$ git init -b main

$ git config --global user.name "Taha"
$ git config --global user.email "taha.khan200075@gmail.com"
```
Output:
```
Initialized empty Git repository in /home/taha/devops-assignment-1/.git/
Taha
taha.khan200075@gmail.com
```
Explanation:

## Part 3, Task 2
Commands:
```
$ echo "# DevOps Assignment 1" > README.md
$ touch answers.md
$ printf '*.log\ntmp/\n.env\n' > .gitignore
$ echo "test log" > server.log
$ mkdir tmp
$ echo "temporary" > tmp/test.txt
$ echo "SECRET=example" > .env
$ git status

$ git add .

$ git commit -m "Set up repository with README, answers and gitignore"
```
Output:
```
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	.gitignore
	README.md
	answers.md

nothing added to commit but untracked files present (use "git add" to track)
```
```
[main (root-commit) 4d90be6] Set up repository with README, answers and gitignore
 3 files changed, 4 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 README.md
 create mode 100644 answers.md
```
Explanation:

