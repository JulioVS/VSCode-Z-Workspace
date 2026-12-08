# IBM Z XPLORE UPDATES BACKUP
# Zowe CLI commands to download files from z/OS

# JAVA1 Challenge

# zowe files download uss-directory /z/z45864/java --directory uss/java
# rm   uss/java/*.class

# REXX3 Challenge

zowe files download am "Z45864.JCL"    -e ".jcl" --po
zowe files download am "Z45864.PANELS" -e ".txt" --po
zowe files download am "Z45864.SOURCE" -e ".txt" --po
zowe files download am "Z45864.SQL"    -e ".sql" --po

mv Z45864/JCL/*    mvs/JCL
mv Z45864/PANELS/* mvs/PANELS
mv Z45864/SOURCE/* mvs/SOURCE
mv Z45864/SQL/*    mvs/SQL

rm -r Z45864

# RUN THIS AS: ./updates.sh
