topic1 - useradd , user mod , groupadd , passowrd aging (chage) , sodo configuration(/etc/sudoers)

useraddd - it is use to create the user account
create user entry in /etc/passwd 
create group entry in /etc/group

command: 
create a user - useradd user1
-m = create home directory
-s = login shell
-u = user ID
-g = primary group
-G = secondary groups


usermod - used to modify an existing user 
it can change - username , uid/gid , groups , home direcotry , shell , account lock /unlock , add user to group , lock a user account 

groupadd - used to create a new group 
adds entry in /etc/group , optionally assigns GID
group matter due to permission management , access control , role base access
command:
create a group - groupadd group1

password agin - chage 
controls password expiry and aging policies
it enforce security , prevent password reuse 

sudo configuration - /etc/sudoers
contol who can run commands as root or other users
sudo is used to avoid direct root login 