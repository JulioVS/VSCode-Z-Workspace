//Z99298SP JOB '&SYSUID',CLASS=(I4Z),
//            NOTIFY=&SYSUID,REGION=0M
//*--------------------------------------------------------------------*
//*                DEFINE PROGRAM
//*--------------------------------------------------------------------*
//*
//  EXPORT SYMLIST=(IMSCLASS)
//  SET IMSCLASS='298'         <== SET TO YOUR IMS CLASS
//*
//*--------------------------------------------------------------------*
//*
//SPOCSTEP EXEC  PGM=CSLUSPOC,
//        PARM=('IMSPLEX=PLEX1,ROUTE=IVP1')
//SYSPRINT DD   SYSOUT=*
//SYSIN    DD   *,SYMBOLS=EXECSYS
 CREATE PGM  NAME(IVPP&IMSCLASS.G) LIKE(RSC(DFSIVP1))
 CREATE TRAN NAME(IVT&IMSCLASS.)   LIKE(RSC(IVTNO)) -
              SET(PGM(IVPP&IMSCLASS.G) CLASS(&IMSCLASS.))
 QUERY  PGM  NAME(IVPP&IMSCLASS.G) SHOW(TRAN)
//*
//*--------------------------------------------------------------------*
//*  RECORD QUERY RESULT FOR VALIDATION -> OUTPUT(IMSDCCHK)
//*--------------------------------------------------------------------*
//SPOCCHK  EXEC  PGM=CSLUSPOC,
//        PARM=('IMSPLEX=PLEX1,ROUTE=IVP1')
//SYSPRINT DD   DISP=SHR,DSN=&SYSUID..OUTPUT(IMSDCCHK),
//           DCB=(LRECL=80,RECFM=FB)
//SYSIN    DD   *,SYMBOLS=EXECSYS
 QUERY  PGM  NAME(IVPP&IMSCLASS.G) SHOW(TRAN)
//*
