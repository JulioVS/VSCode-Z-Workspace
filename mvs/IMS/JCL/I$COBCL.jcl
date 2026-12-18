//I$COBCL  JOB ,CLASS=7,  MSGLEVEL=(2,1),
//            NOTIFY=&SYSUID,REGION=0M
//*----------------------------------------
//*
//  EXPORT SYMLIST=(IMSCLASS,TGTLIB)
//  SET IMSCLASS='298'                 <== SET TO YOUR IMS CLASS
//  SET TGTLIB=&SYSUID..IMS.PGMLIB     <== YOUR MPR PROGRAMS
//*
//*----------------------------------------
//** CHECK TGTLIB EXISTENCE
//CHKLIB   EXEC PGM=IDCAMS
//SYSPRINT DD SYSOUT=*
//SYSIN    DD *,SYMBOLS=EXECSYS
  LISTCAT ENT('&TGTLIB')
//** CREATE TGTLIB IF NEEDED
// IF CHKLIB.RC NE 0 THEN
//ADDLIB   EXEC PGM=IEFBR14
//NEWPGM   DD DISP=(NEW,CATLG,KEEP),DSN=&TGTLIB,
//           SPACE=(TRK,(2,2,2)),LRECL=0,RECFM=U,DSNTYPE=LIBRARY
// ENDIF
//*----------------------------------------
//CMPLNK   PROC IMSRES=DFSF10.SDFSRESL,
//           CEEHLQ=CEE,
//           COBHLQ=IGY650
//*
//COB      EXEC  PGM=IGYCRCTL,REGION=3M
//STEPLIB  DD DISP=SHR,DSN=&COBHLQ..SIGYCOMP
//         DD DISP=SHR,DSN=&CEEHLQ..SCEERUN
//         DD DISP=SHR,DSN=&CEEHLQ..SCEERUN2
//SYSLIN   DD DSN=&&OBJSET,UNIT=SYSDA,DISP=(MOD,PASS),
//           SPACE=(TRK,(3,3)),DCB=(BLKSIZE=1600,LRECL=80,RECFM=FB)
//SYSPRINT DD SYSOUT=*
//SYSUT1   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT2   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT3   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT4   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT5   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT6   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT7   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT8   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT9   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT10  DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT11  DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT12  DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT13  DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSMDECK DD UNIT=SYSDA,SPACE=(TRK,(1,1))
//COB.SYSIN DD  *
       CBL LIST,MAP,XREF,FLAG(I)
/*
//L        EXEC PGM=IEWL,REGION=2048K,PARM='NOXREF,LIST,RENT',
//   COND=(4,LT,COB)
//SYSPRINT DD SYSOUT=*
//SYSLIB   DD DISP=SHR,DSN=&CEEHLQ..SCEELKED
//SYSLIN   DD DSN=&&OBJSET,DISP=(OLD,DELETE)
//         DD DDNAME=SYSIN
//RESLIB   DD DISP=SHR,DSN=&IMSRES
//SYSLMOD  DD DISP=SHR,DSN=&TGTLIB
//SYSUT1   DD UNIT=(SYSDA,SEP=(SYSLMOD,SYSLIN)),
//           DISP=(,DELETE,DELETE),SPACE=(CYL,(1,1))
//L.SYSIN  DD *
  INCLUDE  RESLIB(CBLTDLI)
  ENTRY    DLITCBL
           &MEM(R)
/*
//       PEND
/*
//*************************************************
//* COMPILE AND LINK USER DATABASE LOAD PROGRAMS
//*************************************************
//DFSPROG EXEC CMPLNK
//COB.SYSIN DD *
       CBL NOLIST,NOMAP,NOXREF,FLAG(I)
       IDENTIFICATION DIVISION.
       PROGRAM-ID. IVTNO.

      ******************************************************************

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

      ******************************************************************
      *CONSTANTS
      ******************************************************************
      * RS.NEXT FAILED TO GET A ROW
       77  INVCMD         PIC  X(25) VALUE "PROCESS CODE IS NOT VALID".
       77  MOREINPUT      PIC  X(38)
                 VALUE "DATA IS NOT ENOUGH. PLEASE KEY IN MORE".
       77  NOINPUT        PIC  X(37)
                 VALUE "NO DATA WAS INPUT. PLEASE KEY IN MORE".
       77  NOLAST         PIC  X(27)
                 VALUE "LAST NAME WAS NOT SPECIFIED".
       77  DELETED        PIC  X(17) VALUE "ENTRY WAS DELETED".
       77  ADDED          PIC  X(15) VALUE "ENTRY WAS ADDED".
       77  CONVENDED      PIC  X(22) VALUE "NCNVERSATION HAS ENDED".
       77  DISPLAYED      PIC  X(19) VALUE "ENTRY WAS DISPLAYED".
       77  DISPLAYED-MULT PIC  X(22) VALUE "ENTRIES WERE DISPLAYED".
       77  DISPLAYED-NONE PIC  X(16) VALUE "NO ENTRIES FOUND".
       77  UPDATED        PIC  X(17) VALUE "ENTRY WAS UPDATED".
       77  DISPLAY-FAILED PIC  X(30)
                 VALUE "SPECIFIED PERSON WAS NOT FOUND".
       77  ADD-FAILED     PIC  X(28)
                 VALUE "ADDITION OF ENTRY HAS FAILED".
       77  DELETE-FAILED  PIC  X(28)
                 VALUE "DELETION OF ENTRY HAS FAILED".
       77  UPDATE-FAILED  PIC  X(26)
                 VALUE "UPDATE OF ENTRY HAS FAILED".
      * MESSAGE PROCESSING
       77  VALID-INPUT         PIC 9 VALUE 0.
       77  TERM-IO             PIC 9 VALUE 0.
       77  TERM-LOOP           PIC 9 VALUE 0.
       77  MESSAGE-EXIST       PIC X(2) VALUE 'CF'.

       77  NO-MORE-MESSAGE     PIC X(2) VALUE 'QC'.

      ******************************************************************
      * DATABASE CALL CODES
      *****************************************************************

       77  GU                  PIC  X(04)        VALUE "GU  ".
       77  GHU                 PIC  X(04)        VALUE "GHU ".
       77  GN                  PIC  X(04)        VALUE "GN  ".
       77  GHN                 PIC  X(04)        VALUE "GHN ".
       77  ISRT                PIC  X(04)        VALUE "ISRT".
       77  DLET                PIC  X(04)        VALUE "DLET".
       77  REPL                PIC  X(04)        VALUE "REPL".
       77  NEXT-CALL           PIC  X(04)        VALUE "    ".

      *****************************************************************
      * IMS STATUS CODES
      *****************************************************************

       77  GE                  PIC  X(02)        VALUE "GE".
       77  GB                  PIC  X(02)        VALUE "GB".
       77  II                  PIC  X(02)        VALUE "II".

      *****************************************************************
      * ERROR STATUS CODE AREA
      *****************************************************************

       01  BAD-STATUS.
           05  SC-MSG  PIC X(30) VALUE "BAD STATUS CODE WAS RECEIVED: ".
           05  SC             PIC X(2).

      *****************************************************************
      * SEGMENT AREAS
      *****************************************************************
       01  PHONEBOOK-SEG.
           05  LAST-NAME      PIC  X(10).

           05  FIRST-NAME     PIC  X(10).
           05  EXTENSION      PIC  X(10).
           05  ZIP-CODE       PIC  X(7).
           05  FILLER         PIC  X(3).

      *****************************************************************
      * INPUT/OUTPUT MESSAGE AREA
      *****************************************************************

      *  DATA AREA FOR TRANSACTION INPUT
        01  IVTNO-INPUT-MSG.
        02  IN-LL          PICTURE S9(4) COMP-5.
        02  IN-ZZ          PICTURE S9(4) COMP-5.
        02  IN-TRANCDE     PICTURE X(10).
        02  IN-COMMAND     PICTURE X(8).
        02  IN-RECORD.
            05  IN-LAST-NAME   PICTURE X(10).
            05  IN-FIRST-NAME  PICTURE X(10).
            05  IN-EXTENSION   PICTURE X(10).
            05  IN-ZIP-CODE    PICTURE X(7).

      *  DATA AREA FOR TRANSACTION OUTPUT
        01  IVTNO-OUTPUT-MSG.
            02  OUT-LL              PIC S9(4) COMP-5 VALUE +93.
            02  OUT-ZZ              PIC S9(4) COMP-5 VALUE +0.
            02  OUT-MESSAGE         PIC X(40).
            02  OUT-COMMAND         PIC X(8).
            02  OUT-RECORD.
                05  OUT-LAST-NAME   PIC X(10).
                05  OUT-FIRST-NAME  PIC X(10).
                05  OUT-EXTENSION   PIC X(10).
                05  OUT-ZIP-CODE    PIC X(7).
            02  OUT-SEGMENT-NO      PIC X(4) VALUE '0001'.

      * DATA AREA FOR TRANSACTION OUTPUT
        01  IVTNO-OUTPUT-MSG-50.
            02  OUT-LL-50               PIC S9(4) COMP-5 VALUE +1904.
            02  OUT-ZZ-50               PIC S9(4) COMP-5 VALUE +0.
            02  OUT-MESSAGE-50          PIC X(40).
            02  OUT-COMMAND-50          PIC X(8).
            02  OUT-NUM-RECORDS         PIC S9(3).
            02  OUT-RECORD-50           OCCURS 50 TIMES.
                05  OUT-LAST-NAME-REC   PIC X(10).
                05  OUT-FIRST-NAME-REC  PIC X(10).
                05  OUT-EXTENSION-REC   PIC X(10).
                05  OUT-ZIP-CODE-REC    PIC X(7).

      *****************************************************************
      * SEGMENT SEARCH ARGUMENTS
      *****************************************************************

        01  PHONEBOOK-SSA.
            05  FILLER          PIC  X(08)        VALUE "A1111111".
            05  FILLER          PIC  X(01)        VALUE ' '.


        01  PHONEBOOK-SSA1.
            05  FILLER          PIC  X(08)        VALUE "A1111111".
            05  FILLER          PIC  X(01)        VALUE "(".
            05  FILLER          PIC  X(08)        VALUE "A1111111".
            05  FILLER          PIC  X(02)        VALUE "= ".
            05  LAST-NAME-SSA1  PIC  X(10)        VALUE SPACES.
            05  FILLER          PIC  X(01)        VALUE ")".
            05  FILLER          PIC  X(01)        VALUE ' '.

        01  PHONEBOOK-SSA2.
            05  FILLER          PIC  X(08)        VALUE "A1111111".
            05  FILLER          PIC  X(01)        VALUE "(".
            05  FILLER          PIC  X(08)        VALUE "A1111111".
            05  FILLER          PIC  X(02)        VALUE "GT".
            05  LAST-NAME-SSA2  PIC  X(10)        VALUE SPACES.
            05  FILLER          PIC  X(01)        VALUE ")".
            05  FILLER          PIC  X(01)        VALUE ' '.


       LINKAGE SECTION.

         01  IOPCBA POINTER.
         01  ALTPCBA POINTER.
         01  DBPCB1 POINTER.

      *****************************************************************
      * I/O PCB
      *****************************************************************

        01  LTERMPCB.
            05  LOGTTERM        PIC  X(08).
            05  FILLER          PIC  X(02).
            05  TPSTAT          PIC  X(02).
            05  IODATE          PIC  X(04).
            05  IOTIME          PIC  X(04).
            05  FILLER          PIC  X(02).
            05  SEQNUM          PIC  X(02).

            05  MOD             PIC  X(08).

      *****************************************************************
      * ALTPCB
      *****************************************************************

        01  ALTPCB.
            05  LOGTTERM1        PIC  X(08).
            05  FILLER1          PIC  X(02).
            05  TPSTAT1          PIC  X(02).
            05  IODATE1          PIC  X(04).
            05  IOTIME1          PIC  X(04).
            05  FILLER1          PIC  X(02).
            05  MOD1             PIC  X(08).

      ****************************************************************
      * DATABASE PCB
      *****************************************************************

        01  DBPCB.
            05  DBDNAME         PIC  X(08).
            05  SEGLEVEL        PIC  X(02).
            05  DBSTAT          PIC  X(02).
            05  PROCOPTS        PIC  X(04).
            05  FILLER          PIC  9(08) COMP.
            05  SEGNAMFB        PIC  X(08).
            05  LENKEY          PIC  9(08) COMP.
            05  SENSSSEGS       PIC  9(08) COMP.
            05  KEYFB           PIC  X(20).
            05  FILLER REDEFINES KEYFB.
                07  KEYFB1      PIC  X(9).
                07  FILLER      PIC  X(11).

        PROCEDURE DIVISION.
             ENTRY "DLITCBL"
             USING  IOPCBA, ALTPCBA, DBPCB1.


         BEGIN.
      *    DISPLAY 'IOPCBA: ' IOPCBA.
      *    DISPLAY 'ALTPCBA: ' ALTPCBA.
      *    DISPLAY 'DBPCB1: ' DBPCB1.

           SET ADDRESS OF LTERMPCB TO ADDRESS OF IOPCBA.
           SET ADDRESS OF DBPCB TO ADDRESS OF DBPCB1.

           MOVE 0 TO TERM-IO.

           PERFORM WITH TEST BEFORE UNTIL TERM-IO = 1
             MOVE ZEROS TO IVTNO-INPUT-MSG

             CALL 'CBLTDLI' USING GU, LTERMPCB, IVTNO-INPUT-MSG
             IF TPSTAT  = '  ' OR TPSTAT = MESSAGE-EXIST
             THEN
               PERFORM VALIDATE-INPUT THRU VALIDATE-INPUT-END

      * INPUT WAS VALID, CONTINUE
               IF VALID-INPUT = 0
               THEN
                 EVALUATE IN-COMMAND
                   WHEN 'ADD     '
                     MOVE SPACES TO IVTNO-OUTPUT-MSG
                     PERFORM ADD-CONTACT-ENTRY
                       THRU ADD-CONTACT-ENTRY-END
                   WHEN 'DIS     '
                   WHEN 'DISPLAY '
                     MOVE SPACES TO IVTNO-OUTPUT-MSG
                     PERFORM DISPLAY-CONTACT-ENTRY
                       THRU DISPLAY-CONTACT-ENTRY-END
                   WHEN 'UPDATE  '
                   WHEN 'UPD     '
                     MOVE SPACES TO IVTNO-OUTPUT-MSG
                     PERFORM UPDATE-CONTACT-ENTRY
                       THRU UPDATE-CONTACT-ENTRY-END
                   WHEN 'DELETE  '
                   WHEN 'DEL     '
                     MOVE SPACES TO IVTNO-OUTPUT-MSG
                     PERFORM DELETE-CONTACT-ENTRY
                       THRU DELETE-CONTACT-ENTRY-END
                   WHEN 'SHOW50  '
                     MOVE SPACES TO IVTNO-OUTPUT-MSG-50
                     PERFORM SHOW50-CONTACTS
                       THRU SHOW50-CONTACTS-END
                   WHEN OTHER
                     DISPLAY 'INVALID COMMAND RECIEVED ' IN-COMMAND
                 END-EVALUATE
               END-IF

             ELSE
               IF TPSTAT = NO-MORE-MESSAGE
               THEN

                 MOVE 1 TO TERM-IO
               ELSE
                 DISPLAY 'GU FROM IOPCB FAILED WITH STATUS CODE: '
                   TPSTAT
               END-IF
             END-IF
           END-PERFORM.
             STOP RUN.

      * PROCEDURE TO UPDATE PHONEBOOK ENTRY
       UPDATE-CONTACT-ENTRY.
           MOVE IN-LAST-NAME TO LAST-NAME-SSA1.
           CALL "CBLTDLI"
             USING GHU, DBPCB, PHONEBOOK-SEG, PHONEBOOK-SSA1.
           IF DBSTAT = SPACES
           THEN
             MOVE IN-FIRST-NAME TO FIRST-NAME
             MOVE IN-EXTENSION TO EXTENSION

             MOVE IN-ZIP-CODE TO ZIP-CODE

             CALL "CBLTDLI"
               USING REPL, DBPCB, PHONEBOOK-SEG
             IF DBSTAT = SPACES
             THEN
               MOVE UPDATED TO OUT-MESSAGE
               MOVE IN-COMMAND TO OUT-COMMAND
               MOVE PHONEBOOK-SEG(1:37) TO OUT-RECORD
               MOVE '0001' TO OUT-SEGMENT-NO
             ELSE
               MOVE UPDATE-FAILED TO OUT-MESSAGE
               DISPLAY 'UPDATE-CONTACT - BAD REPL STATUS CODE: '
                 DBSTAT
             END-IF
             ELSE
               MOVE UPDATE-FAILED TO OUT-MESSAGE
               IF DBSTAT NOT = GE AND DBSTAT NOT = GB

               THEN
                 DISPLAY 'UPDATE-CONTACT - BAD GHU STATUS CODE: '
                 DBSTAT
           END-IF
           END-IF.

           PERFORM INSERT-IO THRU INSERT-IO-END.

        UPDATE-CONTACT-ENTRY-END.
           EXIT.

      * PROCEDURE TO DELETE PHONEBOOK ENTRY
        DELETE-CONTACT-ENTRY.
            MOVE IN-LAST-NAME TO LAST-NAME-SSA1.
            CALL "CBLTDLI"
              USING GHU, DBPCB, PHONEBOOK-SEG, PHONEBOOK-SSA1.
            IF DBSTAT = SPACES
            THEN
              CALL "CBLTDLI"
                USING DLET, DBPCB, PHONEBOOK-SEG
              IF DBSTAT = SPACES
              THEN
                MOVE DELETED TO OUT-MESSAGE
                MOVE IN-COMMAND TO OUT-COMMAND
                MOVE PHONEBOOK-SEG(1:37) TO OUT-RECORD
                MOVE '0001' TO OUT-SEGMENT-NO
            ELSE
               MOVE DELETE-FAILED TO OUT-MESSAGE
               DISPLAY 'DELETE-CONTACT - BAD DLET STATUS CODE: '
                 DBSTAT
               END-IF
             ELSE
               MOVE DELETE-FAILED TO OUT-MESSAGE
               IF DBSTAT NOT = GE AND DBSTAT NOT = GB
               THEN
                 DISPLAY 'DELETE-CONTACT - BAD GHU STATUS CODE: '
                   DBSTAT
               END-IF
              END-IF.

             PERFORM INSERT-IO THRU INSERT-IO-END.

         DELETE-CONTACT-ENTRY-END.
           EXIT.

      * PROCEDURE TO DISPLAY PHONEBOOK ENTRY
        DISPLAY-CONTACT-ENTRY.
            MOVE IN-LAST-NAME TO LAST-NAME-SSA1.
            CALL "CBLTDLI"
              USING GU, DBPCB, PHONEBOOK-SEG, PHONEBOOK-SSA1.
            IF DBSTAT = SPACES
            THEN
              MOVE DISPLAYED TO OUT-MESSAGE
              MOVE IN-COMMAND TO OUT-COMMAND
              MOVE PHONEBOOK-SEG(1:37) TO OUT-RECORD
              MOVE '0001' TO OUT-SEGMENT-NO
            ELSE
              MOVE DISPLAY-FAILED TO OUT-MESSAGE
              IF DBSTAT NOT = GE AND DBSTAT NOT = GB
              THEN
               DISPLAY 'DISPLAY-CONTACT - BAD GU STATUS CODE: '
                   DBSTAT
              END-IF
            END-IF.

            PERFORM INSERT-IO THRU INSERT-IO-END.

        DISPLAY-CONTACT-ENTRY-END.
           EXIT.

      * PROCEDURE TO ADD PHONEBOOK ENTRY
        ADD-CONTACT-ENTRY.
            MOVE SPACES TO PHONEBOOK-SEG.
            MOVE IN-RECORD TO PHONEBOOK-SEG.
            CALL "CBLTDLI"
              USING ISRT, DBPCB, PHONEBOOK-SEG, PHONEBOOK-SSA.
            IF DBSTAT = SPACES
            THEN
             MOVE ADDED TO OUT-MESSAGE
             MOVE IN-COMMAND TO OUT-COMMAND
             MOVE IN-LAST-NAME TO OUT-LAST-NAME
             MOVE IN-FIRST-NAME TO OUT-FIRST-NAME
             MOVE IN-EXTENSION TO OUT-EXTENSION
             MOVE IN-ZIP-CODE TO OUT-ZIP-CODE
             MOVE '0001' TO OUT-SEGMENT-NO
           ELSE
            MOVE ADD-FAILED TO OUT-MESSAGE
             IF DBSTAT NOT = II
             THEN
               DISPLAY 'ADD-CONTACT - BAD ISRT STATUS CODE: '
                 DBSTAT
             END-IF
           END-IF.

           PERFORM INSERT-IO THRU INSERT-IO-END.

        ADD-CONTACT-ENTRY-END.
           EXIT.

      *  PROCEDURE TO SHOW 50  PHONEBOOK RECORDS
      * - RETURN FIRST 50  RECORDS OF THE DATABASE IF
      *   NO IN-LAST-NAME PROVIDED
      * - RETURN NEXT 50  RECORDS OF THE DATABASE
      *   AFTER FINDING THE PROVIDED IN-LAST-NAME

      * THIS ROUTINE ASSUMES ORDERED LASTNAME
      * IN THE DATABASE (HIDAM DATABASE).

        SHOW50-CONTACTS.
            MOVE 0 TO TERM-LOOP.
            MOVE 0 TO OUT-NUM-RECORDS.

            MOVE IN-LAST-NAME TO LAST-NAME-SSA2.
            MOVE IN-COMMAND TO OUT-COMMAND.

            CALL "CBLTDLI"
              USING GU, DBPCB, PHONEBOOK-SEG, PHONEBOOK-SSA2.
            IF DBSTAT = SPACES
            THEN
              ADD 1 TO OUT-NUM-RECORDS
              MOVE PHONEBOOK-SEG(1:37)
              TO OUT-RECORD-50(OUT-NUM-RECORDS)

            PERFORM WITH TEST AFTER UNTIL TERM-LOOP = 1
              CALL "CBLTDLI"
                USING GN, DBPCB, PHONEBOOK-SEG
              IF DBSTAT = SPACES
              THEN
                ADD 1 TO OUT-NUM-RECORDS
                MOVE PHONEBOOK-SEG(1:37)
                  TO OUT-RECORD-50(OUT-NUM-RECORDS)
              ELSE
                MOVE 1 TO TERM-LOOP
                IF DBSTAT NOT = GE AND DBSTAT NOT = GB
                THEN
                  MOVE DISPLAY-FAILED TO OUT-MESSAGE-50
                  DISPLAY 'SHOW50-CONTACTS - BAD GN STATUS CODE: '
                    DBSTAT
                 ELSE
                  MOVE DISPLAYED-MULT TO OUT-MESSAGE-50
                END-IF
              END-IF

              IF OUT-NUM-RECORDS = 50
              THEN
                MOVE DISPLAYED-MULT TO OUT-MESSAGE-50
                MOVE 1 TO TERM-LOOP
              END-IF
            END-PERFORM
            ELSE
             IF DBSTAT NOT = GE AND DBSTAT NOT = GB
             THEN
               MOVE DISPLAY-FAILED TO OUT-MESSAGE-50
               DISPLAY 'SHOW50-CONTACTS - BAD GN STATUS CODE: '
                  DBSTAT
             ELSE
               MOVE DISPLAYED-NONE TO OUT-MESSAGE-50
             END-IF
           END-IF.

           PERFORM INSERT-IO-50 THRU INSERT-IO-50-END.

       SHOW50-CONTACTS-END.
           EXIT.

      * PROCEDURE TO VALIDATE TRANSACTION INPUT
         VALIDATE-INPUT.
             MOVE 0 TO VALID-INPUT.

             IF IN-LL < 32
             THEN
               MOVE 1 TO VALID-INPUT
               MOVE MOREINPUT TO OUT-MESSAGE
               PERFORM INSERT-IO THRU INSERT-IO-END

             IF VALID-INPUT = 0
             THEN
               IF IN-COMMAND = 'DIS     ' OR
                  IN-COMMAND = 'DISPLAY ' OR
                  IN-COMMAND = 'DEL     ' OR

                  IN-COMMAND = 'DELETE  ' OR
                  IN-COMMAND = 'SHOW50  '
               THEN
                 IF IN-LL < 25
                 THEN
                   MOVE 1 TO VALID-INPUT
                   IF IN-COMMAND NOT = 'SHOW50  '
                   THEN
                     MOVE MOREINPUT TO OUT-MESSAGE
                     PERFORM INSERT-IO THRU INSERT-IO-END
                   ELSE
                     MOVE MOREINPUT TO OUT-MESSAGE-50
                     PERFORM INSERT-IO-50 THRU INSERT-IO-50-END
                   END-IF
                 END-IF
               ELSE
                IF IN-COMMAND = 'UPD     ' OR
                   IN-COMMAND = 'UPDATE ' OR

                   IN-COMMAND = 'ADD     '
                THEN
                  IF IN-LL < 53
                  THEN
                    MOVE 1 TO VALID-INPUT
                    MOVE MOREINPUT TO OUT-MESSAGE
                    PERFORM INSERT-IO THRU INSERT-IO-END
                  END-IF
                ELSE
                  MOVE 1 TO VALID-INPUT
                  MOVE INVCMD TO OUT-MESSAGE
                  PERFORM INSERT-IO THRU INSERT-IO-END
                END-IF
              END-IF
            END-IF.

            IF VALID-INPUT = 0
              IF IN-LAST-NAME = ZEROS OR

                 IN-LAST-NAME = SPACES AND
                 IN-COMMAND NOT = 'SHOW50  '
              THEN
                MOVE 1 TO VALID-INPUT
                MOVE NOLAST TO OUT-MESSAGE
                PERFORM INSERT-IO THRU INSERT-IO-END
              END-IF
            END-IF.

        VALIDATE-INPUT-END.
           EXIT.

      *  PROCEDURE INSERT-IO : INSERT FOR IOPCB REQUEST HANDLER

        INSERT-IO.
            COMPUTE OUT-LL = LENGTH OF IVTNO-OUTPUT-MSG.
            MOVE 0 TO OUT-ZZ.
            CALL 'CBLTDLI' USING ISRT, LTERMPCB, IVTNO-OUTPUT-MSG.

            IF TPSTAT NOT = SPACES

              THEN
              DISPLAY 'INSERT TO IOPCB FAILED WITH STATUS CODE: '
                 TPSTAT
            END-IF.

        INSERT-IO-END.
           EXIT.

        INSERT-IO-50.
            COMPUTE OUT-LL-50 = LENGTH OF IVTNO-OUTPUT-MSG-50.
            MOVE 0 TO OUT-ZZ-50.
             CALL 'CBLTDLI' USING ISRT, LTERMPCB, IVTNO-OUTPUT-MSG-50.

             IF TPSTAT NOT = SPACES
               THEN
               DISPLAY 'INSERT TO IOPCB FAILED WITH STATUS CODE: '
                  TPSTAT
             END-IF.

         INSERT-IO-50-END.
           EXIT.

//L.SYSIN  DD *,SYMBOLS=EXECSYS
  INCLUDE  RESLIB(CBLTDLI)
  ENTRY    DLITCBL
  NAME     IVPP&IMSCLASS.G(R)
/*
