process manangement in linux - ps , top , htop 
ps - process snapshot shows static snapshots of proccess
common commands ps , ps -e , ps -ef , ps aux 

top - real time process monitor
shows live updating process list
Important keys inside top
P → sort by CPU
M → sort by memory

htop - enhances top 

killing process 
first find out pid
ps -ef | grep process
kill command - kill <pid>

kill signals - 
sigterm(15) - kill -15 pid
sigkill(9)  - force kill 
kill -9 pid 

Signal	Number	Behavior
SIGTERM	15	Graceful shutdown
SIGKILL	9	Force kill
SIGHUP	1	Reload config
SIGSTOP	19	Pause process
SIGCONT	18	Resume process

Background job - runs without blocking the terminal , allowing you to run other commands. 
list background jobs - jobs 
Run a command in background – &
sleep 300 & 
foreground -> background moving running job to background(only works if stopped first)
ctrl + z 
bg %1

bringing job to foreground - fg
fg %1

resume stopped job in background - bg
bg %2

stop a running job - ctrl+z

kill a background job - kill %1
forcefull kill a bg job - kill -9 %1

& → run in background
jobs → list jobs
fg → bring to foreground
bg → resume in background
Ctrl+Z → stop job