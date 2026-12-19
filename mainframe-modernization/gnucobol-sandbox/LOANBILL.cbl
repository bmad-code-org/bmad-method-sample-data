       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOANBILL.
      *================================================================*
      * LOANBILL - MONTHLY LOAN INTEREST, LATE-FEE & REVERSAL BATCH    *
      * FIXED-FORMAT COBOL-85 (COMPILE: cobc -x -Wall LOANBILL.cbl)    *
      *================================================================*
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT TXN-IN-FILE   ASSIGN TO "sample-txns.dat"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-IN-STAT.
           SELECT BILL-OUT-FILE ASSIGN TO "billing-report.txt"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-OUT-STAT.
           SELECT ERR-OUT-FILE  ASSIGN TO "error-txns.dat"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-ERR-STAT.

       DATA DIVISION.
       FILE SECTION.
       FD  TXN-IN-FILE.
       01  TXN-IN-RAW              PIC X(60).
       FD  BILL-OUT-FILE.
       01  BILL-OUT-LINE           PIC X(57).
       FD  ERR-OUT-FILE.
       01  ERR-OUT-LINE            PIC X(65).

       WORKING-STORAGE SECTION.
       01  WS-STATUS.
           05  WS-IN-STAT          PIC XX VALUE SPACES.
           05  WS-OUT-STAT         PIC XX VALUE SPACES.
           05  WS-ERR-STAT         PIC XX VALUE SPACES.
           05  WS-EOF-FLAG         PIC X  VALUE 'N'.
               88  END-OF-FILE     VALUE 'Y'.
           05  WS-FIRST-REC        PIC X  VALUE 'Y'.
           05  WS-ERR-CODE         PIC X(4) VALUE SPACES.
           05  WS-CURR-ACCT        PIC X(8) VALUE SPACES.

      *--- INPUT RECORD (60 BYTES, REDEFINES UNION BY RECORD TYPE) ----
       01  WS-TXN-RECORD.
           05  WS-REC-TYPE         PIC X(1).
               88  REC-IS-PAYMENT  VALUE 'P'.
               88  REC-IS-CHARGE   VALUE 'C'.
               88  REC-IS-REVERSAL VALUE 'R'.
           05  WS-ACCT-NO          PIC X(8).
           05  WS-TXN-DATE         PIC X(8).
           05  WS-REC-BODY         PIC X(43).
           05  WS-PAY-BODY REDEFINES WS-REC-BODY.
               10  WS-PAY-AMT-X    PIC X(9).
               10  WS-PAY-AMT REDEFINES WS-PAY-AMT-X PIC 9(7)V99.
               10  WS-DAYS-LATE-X  PIC X(3).
               10  WS-DAYS-LATE REDEFINES WS-DAYS-LATE-X PIC 9(3).
               10  WS-LOAN-TIER    PIC X(1).
                   88  TIER-PRIME  VALUE 'A'.
                   88  TIER-STD    VALUE 'B'.
                   88  TIER-SUB    VALUE 'C'.
               10  WS-PAY-REF      PIC X(12).
               10  FILLER          PIC X(18).
           05  WS-CHG-BODY REDEFINES WS-REC-BODY.
               10  WS-CHG-PRIN-X   PIC X(9).
               10  WS-CHG-PRIN REDEFINES WS-CHG-PRIN-X PIC 9(7)V99.
               10  WS-APR-BPS-X    PIC X(4).
               10  WS-APR-BPS REDEFINES WS-APR-BPS-X PIC 9(4).
               10  WS-CHG-CODE     PIC X(4).
               10  FILLER          PIC X(26).

      *--- PACKED-DECIMAL (COMP-3) ACCUMULATORS -----------------------
       01  WS-WORK.
           05  WS-CALC-INT         PIC S9(7)V99 COMP-3 VALUE ZERO.
           05  WS-CALC-FEE         PIC S9(7)V99 COMP-3 VALUE ZERO.
       01  WS-ACCT-TOTALS.
           05  WS-ACCT-INT         PIC S9(9)V99 COMP-3 VALUE ZERO.
           05  WS-ACCT-PAY         PIC S9(9)V99 COMP-3 VALUE ZERO.
           05  WS-ACCT-FEE         PIC S9(9)V99 COMP-3 VALUE ZERO.
           05  WS-ACCT-NET         PIC S9(9)V99 COMP-3 VALUE ZERO.
       01  WS-GRAND-TOTALS.
           05  WS-TOT-INT          PIC S9(9)V99 COMP-3 VALUE ZERO.
           05  WS-TOT-PAY          PIC S9(9)V99 COMP-3 VALUE ZERO.
           05  WS-TOT-FEE          PIC S9(9)V99 COMP-3 VALUE ZERO.
           05  WS-TOT-NET          PIC S9(9)V99 COMP-3 VALUE ZERO.
       01  WS-COUNTERS.
           05  WS-VALID-CNT        PIC 9(5) COMP-3 VALUE ZERO.
           05  WS-ERR-CNT          PIC 9(5) COMP-3 VALUE ZERO.

      *--- REPORT (57 BYTES) & ERROR (65 BYTES) OUTPUT LINES ----------
       01  WS-HDR-LINE             PIC X(57) VALUE
           "ACCT-NO      INTEREST    PAYMENTS        FEES     NET-DUE".
       01  WS-SEP-LINE             PIC X(57) VALUE ALL "-".
       01  WS-DTL-LINE.
           05  DL-ACCT             PIC X(8).
           05  FILLER              PIC X(2)        VALUE SPACES.
           05  DL-INT              PIC ----,--9.99.
           05  FILLER              PIC X(1)        VALUE SPACE.
           05  DL-PAY              PIC ----,--9.99.
           05  FILLER              PIC X(1)        VALUE SPACE.
           05  DL-FEE              PIC ----,--9.99.
           05  FILLER              PIC X(1)        VALUE SPACE.
           05  DL-NET              PIC ----,--9.99.
       01  WS-CNT-LINE.
           05  FILLER              PIC X(15) VALUE "VALID RECORDS: ".
           05  CL-VALID            PIC 9(5).
           05  FILLER              PIC X(18) VALUE "   ERROR RECORDS: ".
           05  CL-ERR              PIC 9(5).
           05  FILLER              PIC X(14) VALUE SPACES.
       01  WS-ERR-LINE.
           05  EL-CODE             PIC X(4).
           05  FILLER              PIC X(1)        VALUE "|".
           05  EL-RAW              PIC X(60).

       PROCEDURE DIVISION.
       0000-MAIN.
           OPEN INPUT  TXN-IN-FILE
                OUTPUT BILL-OUT-FILE ERR-OUT-FILE.
           IF WS-IN-STAT NOT = "00"
           OR WS-OUT-STAT NOT = "00"
           OR WS-ERR-STAT NOT = "00"
               DISPLAY "FILE OPEN ERROR IN=" WS-IN-STAT
                       " OUT=" WS-OUT-STAT " ERR=" WS-ERR-STAT
               MOVE 8 TO RETURN-CODE
               STOP RUN
           END-IF.
           WRITE BILL-OUT-LINE FROM WS-HDR-LINE.
           WRITE BILL-OUT-LINE FROM WS-SEP-LINE.
           PERFORM 1000-READ-TXN.
           PERFORM 2000-PROCESS-TXN UNTIL END-OF-FILE.
           IF WS-FIRST-REC = 'N'
               PERFORM 3000-FLUSH-ACCOUNT
           END-IF.
           PERFORM 4000-WRITE-TOTALS.
           CLOSE TXN-IN-FILE BILL-OUT-FILE ERR-OUT-FILE.
           DISPLAY "LOANBILL DONE. VALID=" WS-VALID-CNT
                   " ERRORS=" WS-ERR-CNT.
           STOP RUN.

       1000-READ-TXN.
           READ TXN-IN-FILE INTO WS-TXN-RECORD
               AT END SET END-OF-FILE TO TRUE
           END-READ.

       2000-PROCESS-TXN.
           PERFORM 2100-VALIDATE-TXN.
           IF WS-ERR-CODE NOT = SPACES
               MOVE WS-ERR-CODE   TO EL-CODE
               MOVE WS-TXN-RECORD TO EL-RAW
               WRITE ERR-OUT-LINE FROM WS-ERR-LINE
               ADD 1 TO WS-ERR-CNT
           ELSE
               PERFORM 2200-CHECK-BREAK
               EVALUATE TRUE
                   WHEN REC-IS-CHARGE   PERFORM 2300-APPLY-CHARGE
                   WHEN REC-IS-PAYMENT  PERFORM 2400-APPLY-PAYMENT
                   WHEN REC-IS-REVERSAL PERFORM 2500-APPLY-REVERSAL
               END-EVALUATE
               ADD 1 TO WS-VALID-CNT
           END-IF.
           PERFORM 1000-READ-TXN.

       2100-VALIDATE-TXN.
           MOVE SPACES TO WS-ERR-CODE.
           IF WS-TXN-DATE IS NOT NUMERIC
               MOVE "ERR2" TO WS-ERR-CODE
           ELSE
               EVALUATE TRUE
                   WHEN REC-IS-CHARGE
                       IF WS-CHG-PRIN-X IS NOT NUMERIC
                       OR WS-APR-BPS-X  IS NOT NUMERIC
                           MOVE "ERR2" TO WS-ERR-CODE
                       END-IF
                   WHEN REC-IS-PAYMENT
                   WHEN REC-IS-REVERSAL
                       IF WS-PAY-AMT-X   IS NOT NUMERIC
                       OR WS-DAYS-LATE-X IS NOT NUMERIC
                           MOVE "ERR2" TO WS-ERR-CODE
                       ELSE
                           IF NOT (TIER-PRIME OR TIER-STD OR TIER-SUB)
                               MOVE "ERR3" TO WS-ERR-CODE
                           END-IF
                       END-IF
                   WHEN OTHER
                       MOVE "ERR1" TO WS-ERR-CODE
               END-EVALUATE
           END-IF.

       2200-CHECK-BREAK.
           IF WS-FIRST-REC = 'Y'
               MOVE WS-ACCT-NO TO WS-CURR-ACCT
               MOVE 'N'        TO WS-FIRST-REC
           ELSE
               IF WS-ACCT-NO NOT = WS-CURR-ACCT
                   PERFORM 3000-FLUSH-ACCOUNT
                   MOVE WS-ACCT-NO TO WS-CURR-ACCT
               END-IF
           END-IF.

       2300-APPLY-CHARGE.
           COMPUTE WS-CALC-INT ROUNDED =
               (WS-CHG-PRIN * WS-APR-BPS) / 120000.
           ADD WS-CALC-INT TO WS-ACCT-INT.

       2400-APPLY-PAYMENT.
           ADD WS-PAY-AMT TO WS-ACCT-PAY.
           MOVE ZERO TO WS-CALC-FEE.
           IF WS-DAYS-LATE > 10
               EVALUATE TRUE
                   WHEN TIER-PRIME
                       IF WS-PAY-AMT < 500.00
                           MOVE 15.00 TO WS-CALC-FEE
                       END-IF
                   WHEN TIER-STD
                       COMPUTE WS-CALC-FEE ROUNDED = WS-PAY-AMT * 0.03
                       IF WS-CALC-FEE < 25.00
                           MOVE 25.00 TO WS-CALC-FEE
                       END-IF
                       IF WS-CALC-FEE > 75.00
                           MOVE 75.00 TO WS-CALC-FEE
                       END-IF
                   WHEN TIER-SUB
                       COMPUTE WS-CALC-FEE ROUNDED =
                           35.00 + (WS-PAY-AMT * 0.05)
                       IF WS-CALC-FEE > 150.00
                           MOVE 150.00 TO WS-CALC-FEE
                       END-IF
               END-EVALUATE
               IF WS-DAYS-LATE > 30
                   ADD 50.00 TO WS-CALC-FEE
               END-IF
           END-IF.
           ADD WS-CALC-FEE TO WS-ACCT-FEE.

       2500-APPLY-REVERSAL.
           SUBTRACT WS-PAY-AMT FROM WS-ACCT-PAY.
           IF NOT TIER-PRIME
               ADD 20.00 TO WS-ACCT-FEE
           END-IF.

       3000-FLUSH-ACCOUNT.
           COMPUTE WS-ACCT-NET =
               WS-ACCT-INT + WS-ACCT-FEE - WS-ACCT-PAY.
           MOVE WS-CURR-ACCT TO DL-ACCT.
           MOVE WS-ACCT-INT  TO DL-INT.
           MOVE WS-ACCT-PAY  TO DL-PAY.
           MOVE WS-ACCT-FEE  TO DL-FEE.
           MOVE WS-ACCT-NET  TO DL-NET.
           WRITE BILL-OUT-LINE FROM WS-DTL-LINE.
           ADD WS-ACCT-INT TO WS-TOT-INT.
           ADD WS-ACCT-PAY TO WS-TOT-PAY.
           ADD WS-ACCT-FEE TO WS-TOT-FEE.
           ADD WS-ACCT-NET TO WS-TOT-NET.
           INITIALIZE WS-ACCT-TOTALS.

       4000-WRITE-TOTALS.
           WRITE BILL-OUT-LINE FROM WS-SEP-LINE.
           MOVE "TOTAL   " TO DL-ACCT.
           MOVE WS-TOT-INT TO DL-INT.
           MOVE WS-TOT-PAY TO DL-PAY.
           MOVE WS-TOT-FEE TO DL-FEE.
           MOVE WS-TOT-NET TO DL-NET.
           WRITE BILL-OUT-LINE FROM WS-DTL-LINE.
           MOVE WS-VALID-CNT TO CL-VALID.
           MOVE WS-ERR-CNT   TO CL-ERR.
           WRITE BILL-OUT-LINE FROM WS-CNT-LINE.
