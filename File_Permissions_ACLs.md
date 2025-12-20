standard chmod, chown  , special bits: SUID, SGID , stick bit , access control list(setfacl , get facl )


chmod change mode - used to change the permission of file/directory. 
 each file/dir has 3 permissions: 
 symbol      meaning   value
 r           read        4
 w           write       2 
 x           execute     1

 permission levels - permission level has 3 categories 
 u    - user  
 g    - group
 o    - other
 a    - all

 view permission - ls -ltr
 
 
 change permission inside directory 
 ex - chmod -R 755 /data/app

 special permissions:
 1. SUID(4) - runs program with owner's permissions
        chmod 4755 file
 2. SGID (2) - on file it runs with groups permissions
               on directory new file inherit groups
        chmod 2755 dir
 3. sticky bit - only owner can delete file(used on /temp)
        chmod 1777 /tmp

sticky bit - prevents users from deleting others file, used on /tmp
chmod 1777 - full access to all + sticky bit enables
  suid - run as file owner 
  sgid - run as group owner

a directory where all users can create a file but cnanot delete others files 
  chmod 1777 direcotry

access control list - allow more fine-grained permissions than chmod
check acl support - mount | grep acl

view acl - getfacl
set acl - setfacl 

give permission to special user - 
setfacl -m u:alice:r file

give permission to special group - 
setfacl -m g:dev:rwx file

remove acl from user - 
 setfacl -x u:alice file

remove all acls 
 setfacl -b file

mask - maximum effective permission 
even if user has rwx , mask can restrict it         