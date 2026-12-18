//IXDBPREP JOB ,CLASS=(I4Z),MSGLEVEL=(1,1),
//           NOTIFY=&SYSUID,REGION=0M
//*
//*----------------------------------------
//*
//  EXPORT SYMLIST=(IMSCLASS)
//  SET IMSCLASS='298'             <== SET TO YOUR IMS CLASS
//*
//*----------------------------------------
//*
//SCRATCH  EXEC PGM=IDCAMS,DYNAMNBR=200
//SYSPRINT DD SYSOUT=*
//SYSIN    DD *,SYMBOLS=CNVTSYS
  DELETE &SYSUID..IMS.Z99&IMSCLASS.D1 -
         NONVSAM SCRATCH
  DELETE &SYSUID..IMS.Z99&IMSCLASS.DI CLUSTER
  SET MAXCC=0
//*
//* ALLOCATE DATA SETS
//*
//ALLOCATE EXEC PGM=IDCAMS,DYNAMNBR=200
//SYSPRINT DD SYSOUT=*
//SYSIN    DD *,SYMBOLS=CNVTSYS
  ALLOCATE -
      DSNAME('&SYSUID..IMS.Z99&IMSCLASS.D1') -
      FILE(Z99&IMSCLASS.D1)                -
      STORCLAS(ZXPS)             -
      DATACLAS(ZXPDX)            -
      RECFM(F,B,S)               -
      LRECL(2048)                -
      BLKSIZE(2048)              -
      DSORG(PS)                  -
      NEW CATALOG                -
      SPACE(30) TRACKS
  DEFINE CLUSTER(                                -
          NAME('&SYSUID..IMS.Z99&IMSCLASS.DI') -
            INDEXED                         -
            STORCLAS(ZXPS)                  -
            DATACLAS(ZXPDX)                 -
            KEYS(10 05)                     -
            FREESPACE(10 10)                -
            RECORDSIZE(16 16)               -
            SHAREOPTIONS(3 3)               -
            SPEED                           -
            UNIQUE                          -
            TRACKS(05)                      -
          )                                -
          DATA(                            -
            NAME('&SYSUID..IMS.Z99&IMSCLASS.DI.DATA') -
            CONTROLINTERVALSIZE(2048)       -
          )                                -
          INDEX(                           -
            NAME('&SYSUID..IMS.Z99&IMSCLASS.DI.INDX') -
            CONTROLINTERVALSIZE(4096)       -
          )
//SUBIMSBA EXEC PGM=IEBGENER
//SYSPRINT DD SYSOUT=*
//SYSIN    DD DUMMY
//SYSUT2   DD SYSOUT=(,INTRDR)
//SYSUT1   DD DATA,SYMBOLS=CNVTSYS
//IXDBLOAD JOB ,NOTIFY=&SYSUID,CLASS=(I4Z)
//*
//* THE FOLLOWING STEP LOADS THE TELEPHONE DBD
//*
//IMSBA  PROC  DBRC=N,IRLM=N
//INITDB   EXEC PGM=DFSRRC00,REGION=50M,
//           PARM='DLI,&MBR,&PSB,,,,,,,,,,,&DBRC,&IRLM'
//DFSRESLB DD DISP=SHR,DSN=DFSF10.SDFSRESL
//DFSVSAMP DD DISP=SHR,DSN=DFSF10.PROCLIB(DFSVSM00)
//IEFRDER  DD DUMMY,DCB=BLKSIZE=4096
//IMS      DD DISP=SHR,DSN=&SYSUID..IMS.PSBLIB
//         DD DISP=SHR,DSN=&SYSUID..IMS.DBDLIB
//SYSUDUMP DD SYSOUT=*
//DFSSTAT  DD SYSOUT=*
//PRINTDD  DD SYSOUT=*
//SYSIN    DD DISP=SHR,DSN=ZXP.IMS.TEMPLATE(VDB1DAT1)
//       PEND
//*
//LOAD     EXEC IMSBA,MBR=DFSDDLT0,DBRC=N,PSB=IVPP&IMSCLASS.L
//*
//Z99&IMSCLASS.D1 DD DISP=OLD,DSN=&SYSUID..IMS.Z99&IMSCLASS.D1
//Z99&IMSCLASS.DI DD DISP=OLD,DSN=&SYSUID..IMS.Z99&IMSCLASS.DI
//*
/*EOF
