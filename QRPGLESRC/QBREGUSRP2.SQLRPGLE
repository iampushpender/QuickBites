      ******************** Control Option **********************************************************
        CTL-OPT Option(*NoDebugIO:*SrcStmt) dftactgrp(*no);
      ******************** File Declaration ********************************************************
        Dcl-F QBREGUSRD1 Workstn infds(InfoDS) indds(QBIndDS);
      ******************** Data Structure Declaration **********************************************
        Dcl-Ds InfoDS;
          DevDs  Char(10) Pos(273);
          KeyPressed Char(1) Pos(369);
        End-Ds;
        Dcl-Ds QBIndDS;
          IndType   ind pos(31);
          IndName   ind pos(32);
          IndFName  ind pos(33);
          IndFFname ind pos(34);
          IndGender ind pos(35);
          IndDOB    ind pos(36);
          IndMobNum ind pos(37);
          IndEmail  ind pos(38);
          IndAddr   ind pos(39);
          IndLMark  ind pos(40);
          IndPin    ind pos(41);
          IndPwd    ind pos(42);
          IndCnfPwd ind pos(43);
          IndSecQ   ind pos(44);
          IndSecA   ind pos(45);
        End-Ds;

      ******************** Hex Values For Key Press ************************************************
        Dcl-C F1 const(x'31');
        Dcl-C F2 const(x'32');
        Dcl-C F3 const(x'33');
        Dcl-C F4 const(x'34');
        Dcl-C F5 const(x'35');
        Dcl-C F6 const(x'36');
        Dcl-C F7 const(x'37');
        Dcl-C F8 const(x'38');
        Dcl-C F9 const(x'39');
        Dcl-C F10 const(x'3A');
        Dcl-C F11 const(x'3B');
        Dcl-C F12 const(x'3C');
        Dcl-C Enter const(x'F1');
      ******************** Hex Code For DSPATR *****************************************************
      * Display attributes
      *   Output only (protected, no underline)
        Dcl-C @OO    CONST(X'A0');
      *   Output only, reverse image
        Dcl-C @OOR CONST(X'A1');
      *   Output only, high intensity
        Dcl-C @OOH CONST(X'A2');
      *   Output only, high intensity, reverse image
        Dcl-C @OOHR CONST(X'A3');
      *   Output only, non-display
        Dcl-C @OON CONST(X'A7');
      *   Input/output (unprotected, underline)
        Dcl-C @IO CONST(X'24');
      *   Input/output, reverse image
        Dcl-C @IOR CONST(X'25');
      *   Input/output, high intensity
        Dcl-C @IOH CONST(X'26');
      *   Input/output, non-display
        Dcl-C @ION CONST(X'27');
      ******************** Variables Declaration ***************************************************
      * DCL-S SelGender zoned(2:0) inz(0);
        DCL-S FtrReg char(50);
        DCL-S FtrLog char(50);
      * DCL-S FtrReg char(50);
      * DCL-S FtrReg char(50);
      ******************** Variables Initialization ************************************************
        FtrReg = 'F3=Exit   F5=Regresh   F8=Confirm   F12=Previous';
        FtrLog = 'F2=Forget Password   F3=Exit   F4=Register   F5=Refresh';
      ******************** Start Program  **********************************************************
        Dow *In03 = *Off;
          ExSr RstLogInd;
          QBLOGFKEY = FtrLog;
          ExFmt LOGUSRREC;
          ExSr ChkKeyPressed;
        EndDo;
        ExSr EndPGM;
      ******************** Start Program  **********************************************************
      ******************** Key Press Check Subroutine **********************************************
        BegSr ChkKeyPressed;
          If KeyPressed = ENTER;
          //EMLATTR = @OOR;
            Exsr Validate_Data;
          ElseIf KeyPressed = F3;
            ExSr EndPGM;
          ElseIf KeyPressed = F4;
            If CSRFLD = 'USRTYPE';
              EXFMT REGUSRTYP ;
              IndType = *on;
              If SELUT =1;
                 USRTYPE = 'CUSTOMER';
              ElseIf SELUT = 2;
                 USRTYPE = 'MANAGER';
              Else;
                 QBREGEMSG = 'Select A Valid Option';
                 TYPEATTR = @IOR ;
              EndIf;
            EndIf;
            If CSRFLD = 'USRGENDER';
              EXFMT REGUSRGEN ;
              IndGender = *on;
              If SELG =1;
                 USRGENDER = 'MALE';
              ElseIf SELG = 2;
                 USRGENDER = 'FEMALE';
              ElseIF  SELG = 3;
                 USRGENDER = 'OTHERS';
              Else;
                 QBREGEMSG = 'Select A Valid Option';
                 GENDERATTR = @IOR ;
              EndIf;
            EndIf;
          ElseIf KeyPressed = F5;
            Exsr RefreshSCR;
          ElseIf KeyPressed = F12;
            Exsr RstIndSR;
          Else;
            QBREGEMSG = 'Invalid Function Key';
          EndIf;
        EndSr;
      ******************** Validate Date Subroutine ************************************************
        Begsr Validate_Data;
          QBREGEMSG = 'Validate Data';
        EndSr;
      ******************** Refresh Subroutine ******************************************************
        Begsr RefreshSCR;
          CLEAR REGUSRREC;
        //QBREGEMSG = 'Refresh SR Data';
        EndSr;
      ******************** Reset Login Screen Indicator  *******************************************
        Begsr RstLogIndSR;

        EndSr;
      ******************** Reset Registration Screen Indicator *************************************
        Begsr RstRegInd;
          IndType     = *OFF;
          IndName     = *OFF;
          IndFName    = *OFF;
          IndFFname   = *OFF;
          IndGender   = *OFF;
          IndDOB      = *OFF;
          IndMobNum   = *OFF;
          IndEmail    = *OFF;
          IndAddr     = *OFF;
          IndLMark    = *OFF;
          IndPin      = *OFF;
          IndPwd      = *OFF;
          IndCnfPwd   = *OFF;
          IndSecQ     = *OFF;
          IndSecA     = *OFF;
          TYPEATTR    = @IO;
          NAMEATTR    = @IO;
          FNAMEATTR   = @IO;
          DADNATTR    = @IO;
          GENDERATTR  = @IO;
          DOBATTR     = @IO;
          MOBATTR     = @IO;
          EMLATTR     = @IO;
          ADDRATTR    = @IO;
          LMATTR      = @IO;
          PINATTR     = @IO;
          CTYATTR     = @OO;
          STSATTR     = @OO;
          CNTRYATTR   = @OO;
          PWDATTR     = @IO;
          CNFPWDATTR  = @IO;
          SECQATTR    = @IO;
          SECAATTR    = @IO;
          QBREGFKEY   = *BLANKS;
          QBREGEMSG   = *BLANKS;
        EndSr;
      ******************** End Program  ************************************************************
        BegSr EndPGM;
          *INLR = *ON;
          Return;
        EndSr;
