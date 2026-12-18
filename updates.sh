# IBM Z XPLORE UPDATES BACKUP
# Zowe CLI commands to download files from z/OS

# JAVA1 Challenge

# zowe files download uss-directory /z/z45864/java --directory uss/java
# rm   uss/java/*.class

# New ZXP Challenges

# zowe files download am "Z45864.JCL"    -e ".jcl" --po
# zowe files download am "Z45864.PANELS" -e ".txt" --po
# zowe files download am "Z45864.SOURCE" -e ".txt" --po
# zowe files download am "Z45864.SQL"    -e ".sql" --po

# mv Z45864/JCL/*    mvs/JCL
# mv Z45864/PANELS/* mvs/PANELS
# mv Z45864/SOURCE/* mvs/SOURCE
# mv Z45864/SQL/*    mvs/SQL

# rm -r Z45864

# New IMS Challenges

zowe files download am "Z45864.IMS.DBDSRC" -e ".dbd" --po
zowe files download am "Z45864.IMS.PSBSRC" -e ".pcb" --po
zowe files download am "Z45864.IMS.JCL"    -e ".jcl" --po
zowe files download am "Z45864.OUTPUT"     -e ".txt" --po

mv Z45864/IMS/DBDSRC/* mvs/IMS/DBDSRC
mv Z45864/IMS/PSBSRC/* mvs/IMS/PSBSRC
mv Z45864/IMS/JCL/*    mvs/IMS/JCL
mv Z45864/OUTPUT/*     mvs/OUTPUT

rm -r Z45864

# RUN THIS AS: ./updates.sh
