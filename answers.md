# ASSIGNMENT : 1

## DEVOPS

---
*Submitted By:*  
Muhammad Taha Khan

*Student ID:*  
65996

*Program:*  
DevOps

*Submitted To:*  
MUHAMMAD OWAIS HASSAN

*GitHub Repository:*  
https://github.com/Taha-Coder-New/devops-assignment-1

*Partner's Name:*  
Muhammad Yaseen Izhar

*Date of Submission:*  
6 December 2026
---

### END OF TITLE PAGE

## Part 1

### Question 1
Problem 1: Development and operations teams work in separate silos. Developers want to release changes quickly, while operations wants stability, which leads to poor communication and blame when something fails.
How DevOps fixes it: Both teams share responsibility for the software from development to production, with common goals and regular communication.

Problem 2: Releases are manual, large and infrequent, so they are slow, error-prone and hard to troubleshoot.
How DevOps fixes it: It automates building, testing and deployment (CI/CD) and releases small changes often, so errors are found and fixed sooner.

### Question 2
1. Plan: Define requirements, set priorities and track tasks (for example, GitHub Issues).
2. Code: Write the software and manage changes with version control (Git, GitHub).
3. Build: Compile and package the code into something that can run (for example, Maven or Docker).
4. Test: Run automated tests to find bugs early (for example, Selenium or JUnit).
5. Release: Approve and version a tested build so it is ready for deployment (for example, GitHub Releases).
6. Deploy: Install the release on servers or production (for example, Ansible or Kubernetes).
7. Operate: Keep the application and infrastructure running, and manage configuration and scaling (for example, Linux services).
8. Monitor: Collect logs and metrics, detect problems and feed the findings back into planning (for example, Prometheus or Grafana).

### Question 3
- Culture: Teams collaborate, share responsibility and learn from failures without blaming people.
- Automation: Repetitive work such as testing, deployment and backups is automated.
- Lean: Work in small batches, reduce waste and remove bottlenecks.
- Measurement: Use data such as deployment frequency and failure rate to guide improvements.
- Sharing: Teams share knowledge, tools, feedback and lessons learned.

### Question 4
(a) DORA metrics:
- Speed: Deployment frequency (how often code is deployed) and lead time for changes (time from commit to running in production).
- Stability: Change failure rate (percentage of deployments that cause a failure) and time to restore service (how long recovery takes).

(b) Three Ways:
- Automated test that fails a push within minutes: Second Way (Feedback), because the developer learns about the problem quickly and can fix it.
- Blameless review after an outage: Third Way (Continual Learning and Experimentation), because the team learns from failure and improves the system.
- Small daily releases instead of one big quarterly release: First Way (Flow), because small batches move to users faster and with less risk.

## Part 2, Task 1
Commands:
```
mkdir -p ~/assignment/linux/data/reports
mkdir -p ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```
Output:
```
/home/taha/assignment/linux:
data

/home/taha/assignment/linux/data:
archive  reports

/home/taha/assignment/linux/data/archive:

/home/taha/assignment/linux/data/reports:
```
Explanation: 
Created folder "/reports" and "/archive" inside folder "/data", used -p to create missing parent folder. and ran ls -R to list folders and anything in it.

## Part 2, Task 2
Commands:
```
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
```
Output:
```
total 4
drwxrwxr-x 4 taha taha 4096 Nov 26 20:51 data
-rw-r----- 1 taha taha    0 Nov 26 21:58 report.txt
-rwxr-xr-- 1 taha taha    0 Nov 26 21:58 run.sh
```
Explanation:
Created two files, and set the access permissions, report.txt (640) has Read/Write for owner, Read for group and no rights for others. Whereas run.sh (754) has Read/Write/Execute for owner, Read/Execute for group, and Read rights for others.

![Part 2 Task 2](screenshots/p2t2.png)

## Part 2, Task 3
Commands:
```
cd ~/assignment/linux
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep ERROR server.log | wc -l
grep WARN server.log | wc -l
grep ERROR server.log | grep disk
```
Output:
```
5
2
ERROR disk full
ERROR disk full
ERROR disk full
```
Explanation:
Created a simple log file "server.log", and filtered it to count and see specific log levels. The printf 'INFO...' writes 12 lines of simulated INFO, WARN, and ERROR log entries. grep ERROR with | wc -l (to count list lines) containing ERROR (5 lines), grep WARN with | wc -l (to count list lines) containing WARN (2 lines), and grep ERROR with | grep disk to filter for lines containing "ERROR", and narrowed it down to lines that have "disk" as well (three lines of "ERROR disk full").

## Part 2, Task 4
Commands:
```
sleep 600 &
ps
kill 19285
ps
sleep 600 &
ps
kill -9 19320
ps
```
Output:
```
    PID TTY          TIME CMD
   9293 pts/0    00:00:00 bash
  19285 pts/0    00:00:00 sleep
  19296 pts/0    00:00:00 ps

[1]+  Terminated                 sleep 600

    PID TTY          TIME CMD
   9293 pts/0    00:00:00 bash
  19304 pts/0    00:00:00 ps

[1] 19320

    PID TTY          TIME CMD
   9293 pts/0    00:00:00 bash
  19320 pts/0    00:00:00 sleep
  19322 pts/0    00:00:00 ps

[1]+  Killed                     sleep 600

    PID TTY          TIME CMD
   9293 pts/0    00:00:00 bash
  19329 pts/0    00:00:00 ps
```
Explanation:
Started background process (sleep 600 &), then checked active processes and stopped it (kill 19285), normal kill asks the process to shut down, then checked active processes, then again started background process (sleep 600 &), then checked active processes and sent force-kill signal to terminate it (kill 19320) which immediately terminates the process at the OS kernel level, the program cannot intercept it or clean up, then checked active processes. I would use normal kill first for graceful shutdowns so the process can save data and clean up, and, and kill -9 only when the process is completely frozen or ignores normal kill.

![Part 2 Task 4](screenshots/p2t4.png)

## Part 2, Task 5
Commands:
```
whoami
groups
sudo apt update
```
Output:
```
taha
taha adm cdrom sudo dip plugdev users lpadmin lxd
[sudo: authenticate] Password:
Hit:1 http://archive.ubuntu.com/ubuntu resolute InRelease
Get:2 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Get:3 https://dl.google.com/linux/chrome-stable/deb stable InRelease [2,548 B] 
Get:4 https://dl.google.com/linux/chrome-stable/deb stable/main amd64 Packages [1,402 B] 
Get:5 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Packages [764 kB]     
Get:6 http://archive.ubuntu.com/ubuntu resolute-updates InRelease [137 kB]
Get:7 http://security.ubuntu.com/ubuntu resolute-security/main Translation-en [165 kB]
Get:8 http://archive.ubuntu.com/ubuntu resolute-backports InRelease [137 kB]
Get:9 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Components [46.7 kB]
Get:10 http://security.ubuntu.com/ubuntu resolute-security/universe amd64 Packages [228 kB]              
Get:11 http://security.ubuntu.com/ubuntu resolute-security/universe Translation-en [74.4 kB]     
Get:12 http://security.ubuntu.com/ubuntu resolute-security/universe amd64 Components [62.8 kB]            
Get:13 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 Packages [917 kB]
Get:14 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 Components [110 kB]
Get:15 http://archive.ubuntu.com/ubuntu resolute-updates/universe amd64 Packages [397 kB]                            
Get:16 http://archive.ubuntu.com/ubuntu resolute-updates/universe amd64 Components [208 kB]                          
Get:17 http://archive.ubuntu.com/ubuntu resolute-backports/universe amd64 Components [1,056 B]                       
Fetched 3,389 kB in 7s (495 kB/s)                                                                                    
147 packages can be upgraded. Run 'apt list --upgradable' to see them.
```
Explanation: 
Printed the username of currently logged-in account with "whoami", "groups" listed all the permission groups current user belongs to. sudo apt update: Runs as administrator (sudo) to refresh my system's list of available software packages and updates. This is safer than staying root because elevated permissions apply only to that single command, limiting the damage from accidental typos, stopping background scripts or malware from inheriting full control, and logging exactly which user ran each administrative action.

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
I created a folder, and used git init to track it, which initialized as a local git repository, I then set my name and email for commits to record that I made it. 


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
I created three files, named README.md, answers.md, and .gitignore, and tested the git ignore. I also created server.log, tmp/ and .env for gitignore.
The git status showed: untracked files with .gitignore and README.md and answers.md.
For reference: *.log hides server.log, tmp/ hides the tmp folder, and .env hides .env.
Some files won't appear because I used gitignore to tell Git not to track the specific files. Usually the files which we don't want to push in every commit.
Commit is used for version controlling, recording your progress. Whatever I commit is being recorded in the Git.

## Part 3, Task 3
Commands:
```
git status
echo "Practice repository for DevOps." >> README.md
git status
git add README.md
git status
git commit -m "Update README description"
git status
```
Output:
```
On branch main
nothing to commit, working tree clean

On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   README.md

no changes added to commit (use "git add" and/or "git commit -a")

On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   README.md

[main ada45f1] Update README description
 1 file changed, 1 insertion(+)

On branch main
nothing to commit, working tree clean

```
Explanation:
I navigated into my repository, appended a line to README.md, staged the change (git add), saved it to history (git commit), and used git status after each step to watch the file transition from modified to staged to clean. After editing, the change was in the working directory, after git add, in the staging area; and after git commit, in the local repository.

## Part 3, Task 4
Commands:
```
git remote add origin git@github.com:Taha-Coder-New/devops-assignment-1.git
git push -u origin main
git remote -v
git log --oneline
```
Output:
```
Enumerating objects: 20, done.
Counting objects: 100% (20/20), done.
Delta compression using up to 12 threads
Compressing objects: 100% (17/17), done.
Writing objects: 100% (20/20), 107.38 KiB | 404.00 KiB/s, done.
Total 20 (delta 6), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (6/6), done.
To github.com:Taha-Coder-New/devops-assignment-1.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.

origin	git@github.com:Taha-Coder-New/devops-assignment-1.git (fetch)
origin	git@github.com:Taha-Coder-New/devops-assignment-1.git (push)

8611bb0 (HEAD -> main, origin/main) Add Part 3 Task 3
ada45f1 Update README description
b105cfb Add Part 2 answers
927ac5b Add draft notes for Part 3 task 1 and 2
4d90be6 Set up repository with README, answers and gitignore
```
Explanation: 
Created a new repository, and linked my local repository to the GitHub URL using SSH and saved it under the nickname origin, uploaded my main branch to origins through git push -u origin main. and set it as the default destination with -u, so that the future push commands work without extra arguments.

## Part 4, Task 1
Commands:
```
git switch -c add-notes
echo "My DevOps notes" > notes.md
git add notes.md
git commit -m "Add notes.md"
echo "Branches let me work safely" >> notes.md
git add notes.md
git commit -m "Edit notes.md"
git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```
Output:
```
On branch main
Your branch is up to date with 'origin/main'.

Switched to a new branch 'add-notes'

[add-notes fdf2b41] Add notes.md
 1 file changed, 1 insertion(+)
 create mode 100644 notes.md
 
 [add-notes 1f22775] Edit notes.md
 1 file changed, 1 insertion(+)
 
Switched to branch 'main'
Your branch is up to date with 'origin/main'.

Updating 2c98c2d..1f22775
Fast-forward
 notes.md | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 notes.md
 
Deleted branch add-notes (was 1f22775).

* 1f22775 (HEAD -> main) Edit notes.md
* fdf2b41 Add notes.md
* 2c98c2d (origin/main) Add Part 3 Task 4 answer
* 8611bb0 Add Part 3 Task 3
* ada45f1 Update README description
* b105cfb Add Part 2 answers
* 927ac5b Add draft notes for Part 3 task 1 and 2
* 4d90be6 Set up repository with README, answers and gitignore
```
Explanation:
The merge was a fast-forward. No new commits were made on main after I created add-notes, so Git only had to move the main pointer forward to the latest commit of add-notes. No separate merge commit was needed. I then deleted the branch because its commits are now part of main.

## Part 4, Task 2
Commands:
```
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add greeting.txt"
git switch -c branch-a
echo "Hello from A" > greeting.txt
git add greeting.txt
git commit -m "Change greeting in branch-a"
git switch main
git switch -c branch-b
echo "Hello from B" > greeting.txt
git add greeting.txt
git commit -m "Change greeting in branch-b"
git switch main
git merge branch-a
git merge branch-b
cat greeting.txt
nano greeting.txt
cat greeting.txt
git add greeting.txt
git commit -m "Resolve greeting conflict, keep both"
git log --oneline --graph
```
Output:
```

[branch-b 5573ef0] Change greeting in branch-b
 1 file changed, 1 insertion(+), 1 deletion(-)
 
 Switched to branch 'main'
Your branch is ahead of 'origin/main' by 4 commits.
  (use "git push" to publish your local commits)
  
Updating ffe8b82..28b2427
Fast-forward
 greeting.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 
 Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.

[main dcfe056] Resolve greeting conflict, keep both

Hello from A
Hello from B

*   dcfe056 (HEAD -> main) Resolve greeting conflict, keep both
|\  
| * 5573ef0 (branch-b) Change greeting in branch-b
* | 28b2427 (branch-a) Change greeting in branch-a
|/  
* ffe8b82 Add greeting.txt
* 7b18fd6 Add Part 4 Task 1 answers
* 1f22775 Edit notes.md
* fdf2b41 Add notes.md
* 2c98c2d (origin/main) Add Part 3 Task 4 answer
* 8611bb0 Add Part 3 Task 3
* ada45f1 Update README description
* b105cfb Add Part 2 answers
* 927ac5b Add draft notes for Part 3 task 1 and 2
* 4d90be6 Set up repository with README, answers and gitignore
```
File with conflict markers:
```
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
```
Explanation:
<<<<<<< HEAD marks the start of the version on my current branch, main (which already included branch-a). ======= separates the two versions. >>>>>>> branch-b marks the end of the version coming from branch-b. Git could not resolve this by itself because both branches changed the same line in different ways, and it could not know which one I wanted. I edited the file to keep both greetings, removed the markers, and committed the result.

## Part 4, Task 3

https://github.com/yaseenizhar/devops-assignment-1/pull/2

https://github.com/Taha-Coder-New/devops-assignment-1/pull/2

## Part 4, Task 3
Partner: Yaseen (GitHub: yaseenizhar)

My pull request to my partner: https://github.com/yaseenizhar/devops-assignment-1/pull/2

My partner's pull request to me: https://github.com/Taha-Coder-New/devops-assignment-1/pull/2

Commands:
```
cd ~
git clone git@github.com:Taha-Coder-New/devops-assignment-1-fork.git partner-fork
cd partner-fork
git switch -c add-taha-tip
mkdir tips
gnome-text-editor tips/taha.md
git add tips/taha.md
git commit -m "Add Taha's DevOps tips"
git push -u origin add-taha-tip
cd ~/devops-assignment-1
git pull
ls tips
```
Output:
```
Cloning into 'partner-fork'...
remote: Enumerating objects: 71, done.
remote: Counting objects: 100% (71/71), done.
remote: Compressing objects: 100% (40/40), done.
remote: Total 71 (delta 32), reused 60 (delta 21), pack-reused 0 (from 0)
Receiving objects: 100% (71/71), 136.73 KiB | 94.00 KiB/s, done.
Resolving deltas: 100% (32/32), done.
Switched to a new branch 'add-taha-tip'
[add-taha-tip 30d9dde] Add Taha's DevOps tips
 1 file changed, 3 insertions(+)
 create mode 100644 tips/taha.md
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Delta compression using up to 12 threads
Compressing objects: 100% (3/3), done.
Writing objects: 100% (4/4), 454 bytes | 227.00 KiB/s, done.
Total 4 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
remote:
remote: Create a pull request for 'add-taha-tip' on GitHub by visiting:
remote:      https://github.com/Taha-Coder-New/devops-assignment-1-fork/pull/new/add-taha-tip
remote:
To github.com:Taha-Coder-New/devops-assignment-1-fork.git
 * [new branch]      add-taha-tip -> add-taha-tip
branch 'add-taha-tip' set up to track 'origin/add-taha-tip'.
remote: Enumerating objects: 6, done.
remote: Counting objects: 100% (6/6), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 5 (delta 1), reused 4 (delta 1), pack-reused 0 (from 0)
Unpacking objects: 100% (5/5), 1.30 KiB | 333.00 KiB/s, done.
From github.com:Taha-Coder-New/devops-assignment-1
   e9f2b8b..d11fcfe  main       -> origin/main
Updating e9f2b8b..d11fcfe
Fast-forward
 tips/yaseen.md | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 tips/yaseen.md
yaseen.md
```
Explanation:
I cloned my fork of my partner's repository and created a branch called add-taha-tip, so my changes stayed separate from main. I added tips/taha.md with three lines of DevOps advice, committed it and pushed the branch to my fork. I then opened a pull request to my partner's repository with a title and description. My partner opened a pull request to my repository. I reviewed it with two comments, including one on a specific line, approved it and merged it. Finally, I ran git pull to bring the merged change to my computer, and ls tips showed yaseen.md.

## Part 4, Task 4
Commands:
```
echo "Part 6 notes: scripts go in scripts/." >> README.md
git add README.md
git commit -m "Add Part 6 notes. Closes #1"
git push
```
Output:
```
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Delta compression using up to 12 threads
Compressing objects: 100% (3/3), done.
Writing objects: 100% (3/3), 351 bytes | 351.00 KiB/s, done.
Total 3 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
To github.com:Taha-Coder-New/devops-assignment-1.git
   4677578..2c5ad36  main -> main
```
Issue link: https://github.com/Taha-Coder-New/devops-assignment-1/issues/1

Explanation:
I created an issue titled "Add Part 6 notes" with the documentation label. I then added a note, committed it and pushed it to main. Because the commit message contained "closes #1", GitHub Closes the issue automatically when the commit reached main.

## Part 5, Task 1
Commands:
```
sudo systemctl stop apache2
systemctl status apache2
systemctl is-active apache2
sudo systemctl start apache2
systemctl status apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
journalctl -u apache2 --since today --no-pager
```
Output:
```
[sudo: authenticate] Password:
○ apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: inactive (dead) since Sat 2026-12-05 18:09:41 PKT; 7s ago
   Duration: 29min 52.968s
 Invocation: 1556ebb6be2d47e6a6fa5c787f6826c8
       Docs: https://httpd.apache.org/docs/2.4/
    Process: 12216 ExecStart=/usr/sbin/apachectl start (code=exited, status=0/SUCCESS)
    Process: 13566 ExecStop=/usr/sbin/apachectl graceful-stop (code=exited, status=0/SUCCESS)
   Main PID: 12216 (code=exited, status=0/SUCCESS)
     Status: "Total requests: 11; Idle/Busy workers 100/0;Requests/sec: 0.00614; Bytes served/sec:  67 B/sec"
   Mem peak: 9M
        CPU: 630ms

Dec 05 17:39:47 Precision-7530 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 05 17:39:47 Precision-7530 systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 05 18:09:40 Precision-7530 systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 05 18:09:41 Precision-7530 systemd[1]: apache2.service: Deactivated successfully.
Dec 05 18:09:41 Precision-7530 systemd[1]: Stopped apache2.service - The Apache HTTP Server.

inactive

● apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: active (running) since Sat 2026-12-05 18:10:05 PKT; 6s ago
 Invocation: aaac4e3e3198412eaaec8f060e5e6bc0
       Docs: https://httpd.apache.org/docs/2.4/
   Main PID: 13606 (apache2)
     Status: "Processing requests..."
      Tasks: 55 (limit: 18225)
     Memory: 6.5M (peak: 7.1M)
        CPU: 233ms
     CGroup: /system.slice/apache2.service
             ├─13606 /usr/sbin/apache2 -k start -DFOREGROUND
             ├─13609 /usr/sbin/apache2 -k start -DFOREGROUND
             └─13610 /usr/sbin/apache2 -k start -DFOREGROUND

Dec 05 18:10:05 Precision-7530 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 05 18:10:05 Precision-7530 systemd[1]: Started apache2.service - The Apache HTTP Server.

Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
enabled

Dec 05 17:31:38 Precision-7530 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 05 17:31:38 Precision-7530 systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 05 17:33:58 Precision-7530 systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 05 17:33:58 Precision-7530 systemd[1]: apache2.service: Deactivated successfully.
Dec 05 17:33:58 Precision-7530 systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Dec 05 17:37:29 Precision-7530 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 05 17:37:30 Precision-7530 systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 05 17:39:18 Precision-7530 systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 05 17:39:18 Precision-7530 systemd[1]: apache2.service: Deactivated successfully.
Dec 05 17:39:18 Precision-7530 systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Dec 05 17:39:47 Precision-7530 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 05 17:39:47 Precision-7530 systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 05 18:09:40 Precision-7530 systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 05 18:09:41 Precision-7530 systemd[1]: apache2.service: Deactivated successfully.
Dec 05 18:09:41 Precision-7530 systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Dec 05 18:10:05 Precision-7530 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 05 18:10:05 Precision-7530 systemd[1]: Started apache2.service - The Apache HTTP Server.
```
Explanation:
systemctl start runs the apache2 service immediately in the current session, but by itself it does not make the service start again after a reboot. systemctl enable sets the service to start automatically at boot, but by itself it does not start the service right away.

![Part 5 Task 1](screenshots/p5t1.png)
![Part 5 Task 1, enable and logs](screenshots/p5t1b.png)

## Part 5, Task 2
Commands (first terminal):
```
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV
```
Output (first terminal):
```
staging
staging
```
Commands (new terminal):
```
echo $APP_ENV
printenv APP_ENV
```
Output (new terminal):
```

```
Explanation:
In the first terminal, export created the APP_ENV variable with the value staging, so both echo and printenv showed it. In the new terminal, the variable did not exist: echo printed an empty line and printenv printed nothing. This happens because export only affects the current shell and the programs started from it, and a separately opened terminal does not receive it. To make the variable permanent for my user, I would add the line export APP_ENV=staging to the ~/.bashrc file, then open a new terminal or run source ~/.bashrc.

![Part 5 Task 2](screenshots/p5t2.png)

## Part 5, Task 3
Note: I could not reach a partner's machine, so I used `ssh localhost` (my own PC acting as the second machine). The key pair was created earlier when I set up GitHub, so I did not generate it again.

Commands:
```
hostname -I
ssh-keygen -t ed25519 -C "you@example.com"
ls -l ~/.ssh/id_ed25519*
ssh-copy-id localhost
ssh localhost
exit
cd ~
echo "Hello from Taha" > hello-from-taha.txt
scp hello-from-taha.txt localhost:~/hello-copy.txt
cat ~/.ssh/authorized_keys
```
Output:
```
authorized_keys  id_ed25519  id_ed25519.pub  known_hosts  known_hosts.oldid_ed25519.pub)

/usr/bin/ssh-copy-id: INFO: Source of key(s) to be installed: ssh-add -L
The authenticity of host 'localhost (127.0.0.1)' can't be established.
ED25519 key fingerprint is: SHA256:cc22+8qXSUjv8aFjaq2B5H0q4+oDU/baWiKyAway0WI
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
/usr/bin/ssh-copy-id: INFO: attempting to log in with the new key(s), to filter out any that are already installed
/usr/bin/ssh-copy-id: INFO: 1 key(s) remain to be installed -- if you are prompted now it is to install the new keys
taha@localhost's password: 

Number of key(s) added: 1

Welcome to Ubuntu 26.04.1 LTS (GNU/Linux 7.0.0-44-generic x86_64)

 * Documentation:  https://docs.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

3 devices have a firmware upgrade available.
Run `fwupdmgr get-upgrades` for more information.


Expanded Security Maintenance for Applications is not enabled.

138 updates can be applied immediately.
To see these additional updates run: apt list --upgradable

Enable ESM Apps to receive additional future security updates.
See https://ubuntu.com/esm or run: sudo pro status


3 devices have a firmware upgrade available.
Run `fwupdmgr get-upgrades` for more information.

logout
Connection to localhost closed.

hello-from-taha.txt                           100%   16    14.4KB/s   00:00

ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBiekyQUm9rKAaoSo1t2Kp50eRUXNwJq62MzYjD1xPw+ you@example.com
```
Explanation:
I used an SSH key pair made of a private key (id_ed25519) and a public key (id_ed25519.pub). I used ssh-copy-id to add my public key to ~/.ssh/authorized_keys, which lists the keys allowed to log in to this account. I then connected with ssh localhost without typing my account password. I used scp to copy hello-from-taha.txt securely over SSH into my home directory, saving it as hello-copy.txt.

The private key must stay private. It should never be shared or committed to Git. The public key is safe to share. If someone got my private key and could unlock it (or it had no passphrase), they could log in as me on any machine or service that trusts the matching public key.

![Part 5 Task 3](screenshots/p5t3.png)

## Part 6, Task 1
Script (scripts/sys_report.sh):
```
#!/bin/bash (Shebang)
HOST=$(hostname)
TODAY=$(date +%F)
echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "User: $(whoami)"
echo "Disk usage of /:"
df -h /
```
Commands:
```
chmod +x scripts/sys_report.sh
./scripts/sys_report.sh
```
Output:
```
Hostname: Precision-7530
Date: 2026-12-05
User: taha
Disk usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdb1        39G   14G   24G  36% /
```
Explanation:
The first line, #!/bin/bash, tells the system to run the script with Bash. I used command substitution, $(...), to store the output of hostname in the HOST variable and today's date in the TODAY variable. date +%F gives the date in YYYY-MM-DD format. The script then prints the hostname, the date and the current user (using whoami). Finally, df -h / shows the size, used space and available space of the root filesystem in a human-readable form. I used chmod +x to make the script executable and ran it with ./scripts/sys_report.sh.

## Part 6, Task 2
Script (scripts/backup_linux.sh):
```
#!/bin/bash
SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE" ]; then
    echo "Error: source folder $SOURCE does not exist"
    exit 1
fi

mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/linux-$TIMESTAMP.tar.gz" -C "$HOME/assignment" linux
echo "Backup created: $BACKUP_DIR/linux-$TIMESTAMP.tar.gz"
```
Commands:
```
chmod +x scripts/backup_linux.sh
./scripts/backup_linux.sh
echo $?
tar -tzf ~/assignment/backups/linux-*.tar.gz
mv ~/assignment/linux ~/assignment/linux_old
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux_old ~/assignment/linux
```
Output:
Output:
```
Backup created: /home/taha/assignment/backups/linux-2026-12-05-1721.tar.gz
0
linux/
linux/run.sh
linux/data/
linux/data/archive/
linux/data/reports/
linux/report.txt
linux/server.log
Error: source folder /home/taha/assignment/linux does not exist
1
```
Explanation:
Is it good?

Explanation
This script backs up the linux folder into a compressed .tar.gz archive. SOURCE and BACKUP_DIR store the folder paths, and TIMESTAMP uses command substitution with date to get the format YYYY-MM-DD-HHMM. The if statement checks whether the source folder exists. If it does not, the script prints an error and exits with code 1. Otherwise, mkdir -p creates the backup folder if it is missing, and tar -czf creates the compressed archive (c = create, z = gzip, f = file name). The -C option makes tar start inside the assignment folder, so the archive stores paths beginning with linux/.

## Part 6, Task 3
Script (scripts/site_check.sh):
```
#!/bin/bash
CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$CODE" -eq 200 ]; then
    echo "OK"
else
    echo "FAIL $CODE"
    exit 1
fi
```
Commands:
```
chmod +x scripts/site_check.sh
./scripts/site_check.sh
echo $?
sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
sudo systemctl start apache2
```
Output:
```
OK
0
FAIL 000
1
```
Explanation:
This script checks whether the web server at http://localhost is responding. It uses curl with -s for silent mode, -o /dev/null to discard the page content, and -w "%{http_code}" to print only the HTTP status code. Command substitution stores that code in the CODE variable. If the code is 200, the script prints OK. Otherwise, it prints FAIL with the code and exits with code 1.

With apache2 running, the script printed OK and echo $? showed 0, meaning success. After I stopped apache2, it printed FAIL 000 and the exit code was 1. The code 000 means curl received no HTTP response, because the web server was not running. I then started apache2 again.

## Part 6, Task 4
Commands:
```
crontab -e
sudo systemctl start apache2
crontab -l
tail ~/assignment/cron.log
```
Cron line used:
```
*/2 * * * * /home/taha/devops-assignment-1/scripts/site_check.sh >> /home/taha/assignment/cron.log 2>&1
```
Output:
```
no crontab for taha - using an empty one
Select an editor.  To change later, run select-editor again.
  1. /bin/nano        <---- easiest
  2. /usr/bin/vim.tiny
  3. /bin/ed

Choose 1-3 [1]: 1
crontab: installing new crontab

*/2 * * * * /home/taha/devops-assignment-1/scripts/site_check.sh >> /home/taha/assignment/cron.log 2>&1

OK
OK
OK
OK
OK
OK
```
Time fields (written, not installed):
```
(a) Every day at 14:30:               30 14 * * *
(b) Every Monday to Friday at 06:00:  0 6 * * 1-5
```
Explanation:
Cron runs commands automatically on a schedule. I used crontab -e to add a job that runs site_check.sh every 2 minutes (*/2 in the minute field). The other four fields are *, meaning every hour, day of the month, month and day of the week. I used absolute paths because cron runs with a limited environment and may not start in the folder I expect. The >> operator appends the output to cron.log without overwriting it, and 2>&1 sends error messages to the same file. I checked the job with crontab -l and viewed the log with tail. The repeated OK lines show that the script ran several times and the web server returned status 200.

The five cron time fields are minute, hour, day of month, month and day of week. In (a), 30 14 * * * means 14:30 every day. In (b), 0 6 * * 1-5 means 06:00 from Monday (1) to Friday (5).


