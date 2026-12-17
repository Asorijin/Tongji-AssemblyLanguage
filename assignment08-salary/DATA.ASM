;===========================================================
; DATA.ASM
; Raw data for the salary calculation (1975..1995).
;   YEARS     : 21 strings of 4 characters
;   REVENUES  : 21 dwords (income, thousands of dollars)
;   EMPLOYEES : 21 words  (number of employees)
;===========================================================
.MODEL SMALL
.DATA
        PUBLIC YEARS, REVENUES, EMPLOYEES, CRLF

    YEARS     DB '1975','1976','1977','1978','1979','1980','1981'
              DB '1982','1983','1984','1985','1986','1987','1988'
              DB '1989','1990','1991','1992','1993','1994','1995'

    REVENUES  DD 16,22,382,1356,2390,8000,16000,24486,50065,97479
              DD 140417,197514,345980,590827,803530,1183000,1843000
              DD 2759000,3753000,4649000,5937000

    EMPLOYEES DW 3,7,9,13,28,38,130,220,476,778
              DW 1001,1442,2258,2793,4037,5635,8226,11542
              DW 14430,15257,17800

    CRLF      DB 0DH,0AH,'$'
END
