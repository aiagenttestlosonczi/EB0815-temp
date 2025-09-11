//2021.08.14. 34G polar diagram
//2021.08.08. mintakerekes, LP szûrõs bõvítés, szenzor sw min. ver 0.77
//2021.04.01. Egy golyós fogütés mérõ teszt prg.
//2021.04.03. 16 byte PA,PB, PC értékek a sub pixel számításhoz
//2021.04.04. AD 12Bit
unit FOGUnit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, VaClasses, VaComm,strUtils, VrControls,
  VrThreads, Grids,Math,IniFiles,jpeg,
  AdvPageControl,  AdvGroupBox, AdvPanel
  ;
  {$OPTIMIZATION OFF}
type

   RX_puffer = packed Record
    A5,
    A56 : byte;
    FMax,
    TMax,
    PA,PB, PC,
    X1,X2,X3   : Word;
  End;

 type
   CMD_puffer = packed Record
    CMD: AnsiChar;
    VAL: Word;
    CSum:AnsiChar;
  End;

  type CMD10 = packed record
      C1,
      C2:AnsiChar;
      m:real;
      Exp,y:byte;
   end;


  type
     St_puffer = packed Record
     A5 : byte;
     ID: array[1..2] of ansichar;
     St: Byte;
     FHist:Word;
     LPN:Byte;
  End;


  TFOG21 = class(TFrame)
    Memo1: TMemo;
    SBar: TStatusBar;
    Log1: TCheckBox;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Label1: TLabel;
    Label9: TLabel;
    Button4: TButton;
    Button3: TButton;
    Label2: TLabel;
    cbSorszam: TCheckBox;
    lblCpF: TLabel;
    Button2: TButton;
    lblUtes: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    lblRPM: TLabel;
    Label8: TLabel;
    Label7: TLabel;
    lblSpR: TLabel;
    Panel1: TPanel;
    cbRDisplay: TCheckBox;
    lblFogtav: TLabel;
    label10: TLabel;
    Label11: TLabel;
    label12: TLabel;
    lblSubPixel: TLabel;
    PG: TImage;
    btnIitPolar: TButton;
    TabSheet2: TTabSheet;
    btnNull: TButton;
    lblDist: TLabel;
    edt_m: TEdit;
    Label3: TLabel;
    lblPN: TLabel;
    edt_fog: TEdit;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    lblNUtes: TLabel;
    lblUMax: TLabel;
    lblUMin: TLabel;
    Label14: TLabel;
    lblDutes: TLabel;
    Label16: TLabel;
    Button5: TButton;
    cbInverz: TCheckBox;
    cbLP1: TCheckBox;
    ModeGroupe: TRadioGroup;
    Label18: TLabel;
    edtLPPar: TEdit;
    Label19: TLabel;
    edtFHist: TEdit;
    XScale: TScrollBar;
    ShowMinMax: TCheckBox;
    XPos: TScrollBar;
    Comm1: TVaComm;

    cbDiagram: TCheckBox;
    cbPolarDiagram: TCheckBox;
    YOffset: TScrollBar;
    cbRepPolar: TCheckBox;
    ctrlAC: TButton;
    btnFogNull: TButton;
    cbSLP: TComboBox;
    Label20: TLabel;
    Label21: TLabel;
    SHist: TEdit;
    btnSetSenHist: TButton;
    SaveForm: TButton;
    lblTime: TLabel;
    SensorGoup: TGroupBox;
    btnSaveToEE: TButton;
    btnReadFromEE: TButton;
    cbLPFilter: TCheckBox;
    btnRUN: TButton;
    lblRUN: TLabel;
    btnSt: TButton;
    btnDef: TButton;
    grpSensor: TGroupBox;
    cbWDT: TCheckBox;
    edtSNR: TEdit;
    btnSnr: TButton;
    btmRdSnr: TButton;
    lblSNR: TLabel;
    btnStartUtesMeres: TButton;
    Label17: TLabel;
    Label15: TLabel;
    cbAutoStart: TCheckBox;
    btnFogStart: TButton;
    edt_elofutas: TEdit;
    Label22: TLabel;
    btnSenWr_m: TButton;
    btnSenRd_m: TButton;
    pnT: TPanel;
    pnS: TPanel;
    lblKey: TLabel;
    Label24: TLabel;
    Label23: TLabel;
    cbCMDLog: TCheckBox;
    YSCale: TScrollBar;
    Label25: TLabel;
    X: TLabel;
    lblDmcStatic: TLabel;


//    procedure FormCreate(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonCloseClick(Sender: TObject);

//    procedure EditDevNameChange(Sender: TObject);
    procedure Button1Click(Sender: TObject);

//    procedure COMPortsRefresh(Sender: TObject);

    procedure Comm1RxChar(Sender: TObject; Count: Integer);
    procedure Fzero(Sender: TObject);
//    procedure FormShow(Sender: TObject);
    procedure cbRDisplayClick(Sender: TObject);
    procedure btnInitPolarClick(Sender: TObject);
//    procedure Polar2xy(V:Real;n,FN:integer;var x0,y0:integer);
    procedure PolarFOG(V:Real;n,FN:integer;LineTo:boolean);

    procedure btnNullClick(Sender: TObject);
    procedure PGMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure PGMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure edt_mExit(Sender: TObject);
    procedure edt_fogExit(Sender: TObject);
    procedure cbInverzClick(Sender: TObject);
    procedure SensorMODE(Sender: TObject);
    procedure FOGProc(Sender: TObject);
    procedure PGScope(N: Integer);
    procedure edtFHistExit(Sender: TObject);
    procedure CloseForm(Sender: TObject; var Action: TCloseAction);
    procedure XScaleChange(Sender: TObject);
    procedure XPosChange(Sender: TObject);
    procedure cbDiagramClick(Sender: TObject);
    procedure cbPolarDiagramClick(Sender: TObject);
    function  toReal(var s:ansiString):real;
    procedure lblDutesDblClick(Sender: TObject);
    procedure LoadHWPar(read:boolean);

    procedure DLoadSensor(Sender: TObject);


 //   procedure KerekTipusClick(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure btnFogNullClick(Sender: TObject);
    procedure YOffsetChange(Sender: TObject);
    procedure cbSLPKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure RefRPM(Sender: TObject);
//    procedure SaveFormClick(Sender: TObject);

    procedure SendCMD(CMD:AnsiString);
    procedure SensorLP(Sender: TObject);
    procedure SensorHist(Sender: TObject);
    procedure btnSaveToEEClick(Sender: TObject);
    procedure btnReadFromEEClick(Sender: TObject);
    procedure cbLPFilterClick(Sender: TObject);
    procedure cbRUNClick(Sender: TObject);
    procedure btnStClick(Sender: TObject);
    procedure btnDefClick(Sender: TObject);
    procedure cbWDTClick(Sender: TObject);
    procedure btnSnrClick(Sender: TObject);
    procedure btmRdSnrClick(Sender: TObject);
    procedure btnStartUtesMeresClick(Sender: TObject);
    procedure Naplo(es:string);
    procedure btnFogStartClick(Sender: TObject);
    procedure edt_elofutasExit(Sender: TObject);
    procedure btnSenWr_mClick(Sender: TObject);
    procedure btnSenRd_mClick(Sender: TObject);
    procedure YSCaleChange(Sender: TObject);

    function strToFloatP(s:string):Real;

//    procedure COMMWr(s:AnsiString);

//    procedure XTest(Sender: TObject);

  public
    { Public declarations }

    function LastMax:real;    //um!!!
    function LastMin:real;    //um!!!
    function AktVAl:real;    //um!!!
    function AktFogVAl:real;    //um!!!

    procedure OpenFOGIniFile;
    procedure InitVars(FInit:boolean);

    var
   init:boolean;

  published


  private

  var

  FMaxLast,FMinLast:real;

  FCnt,CiklusCnt:integer;
  Max,Min,Dis,Val:real;
  NMax,NMin:real;
  UMax,UMin:real;

  RNull,LastVal,RDiff:real;
  FTime:DWord;
  GotoFirst:Boolean;

  FStart:integer;
  MX,MY:integer;
  Sen_m:real;    //real
  NFog:integer;
  EFog:Integer;

  exePath:string;
  FOGIni:TIniFile;

  ScopeData: array [0..40000]of integer;
  ScopeData2:array [0..40000]of byte;
  scopeP:integer;

  RScopeData: array [0..4000]of integer;
  RScopeData2:array [0..4000]of byte;
  RscopeP:integer;
  RMaxP:Integer;

  LPVal:real;

  //1. st stage
  LP1Val:real;
  LP1Par1:Real;
  LP1Par2:Real;

  //2nd stage
  LP2Val:real;
  LP2Par1:Real;
  LP2Par2:Real;

  MYScale:real;
  MXScale:Real;
  FindSeq:Integer;
  FMin,FMax,FMaxMax,FMaxMin,FMin1,FMin2,FMin3:real;
  FMaxLastY:integer;
  MaxP,MinP,MinP1,MinP2:integer;
  SCMD:AnsiString;
  EgyciklusUtes:boolean;

  FogMax1,FogMax2:real;
  FMP1,FMP2:integer;
  FProfil:array [0..100]of real;

  OpenPort:Integer;
  FogHis:Real;
  PlsClrDelta:boolean;

  OrigoX:integer;//350;
  OrigoY:Integer;
  dR:Integer;//25;//50;
  POlarNull:real;
  TFord,FogTimer:DWord;
  NextCntFoto:integer;
  St: St_puffer;

  CompBusy:Boolean;
 end;

var
  FOG21: TFOG21;
  FOGPanelColor:TColor=clyellow;

  const
  //  type Status = packed record
      WatchDog =1;
      Inverz=2;
      LPOn=4;
      Run=8;



implementation

{$R *.DFM}

//procedure TFOG21.COMMWr(s:AnsiString);
//begin
//     Comm1.WriteBuf(s[1],4);
//     if cbCMDLog.Checked then   Memo1.Lines.Append('CMWr:'+s);
//
//end;

function TFOG21.strToFloatP(s:string):Real;
begin
 Result:= strToFloat(StringReplace(s,'.',',',[rfReplaceAll]));
end;



function TFOG21.toReal(var s:ansiString):real;
begin
try
// if Pos('.',s)>0 then  s[Pos('.',s)]:=',';
//  Result:=strToFloatP(s);
 Result:= strToFloat(StringReplace(s,'.',',',[rfReplaceAll]));
except
  Result:=0;
end;
end;




procedure  TFOG21.InitVars(FInit:boolean);
begin
  init:=Finit;
  if not init then exit;

  FStart:=2;
  Sen_m:=1.0;    //real
  NFog:=37;
  EFog:=5;
  scopeP:=0;
  RscopeP:=0;
  RMaxP:=0;
  LP1Par1:=0.95;
  LP1Par2:=0.05;

  LP2Par1:=0.95;
  LP2Par2:=0.05;

  MYScale:=1;
  MXScale:=1;
  OpenPort:=10;
  FogHis:=0.004;
  OrigoX:=500;//350;
  OrigoY:=500;
  dR:=15;//25;//50;
  POlarNull:=0;
  NextCntFoto:=0;
  GotoFirst:=true;

end;

procedure  TFOG21.OpenFOGIniFile;
begin
 //OptoKey:=
 //lblKey.Caption;
 //if init then
    try
      //    init:=false;
         FOGIni:=TIniFile.Create(extractfilepath(application.ExeName)+'VTM.ini');
         FOGIni.UpdateFile;

         DoubleBuffered := True;
         PageControl1.ActivePageIndex:=0;
        //?? btnInitPolarClick(nil);

       //  ShowMessage(key);

         LoadHWPar(true);


    except; end;
end;




procedure TFOG21.Comm1RxChar(Sender: TObject; Count: Integer);
var
  d,m,R,RMin,Ut:real;
  A,B,C,Max2,YS:real;

  F,T:integer;
  A5:byte;
  TF:DWord;
  P:RX_puffer;

  x,y,z,n,i:integer;
  Last:Boolean;
  PL:integer;
  s:string;
  begin

  TF:= GetTickCount-FTime;
  FTime:= GetTickCount;  //Fogtime

  m:=Sen_m /300/100;

  sleep(2);
  while comm1.ReadBufUsed >=16 do
     begin
        A5:=0;
        while (A5<>$A5) and (comm1.ReadBufUsed >3)do Comm1.Readbuf(A5,1);   //A5 kereses
        if A5<>$A5 then  exit;   //1. A5?

        Comm1.Readbuf(P.A56,1);     //Value

        Label15.Caption:='A56:'+IntToHex(P.A56,2);Label15.Refresh;

        N:=0;
        if P.A56=$A7 then N:=1;
        if P.A56=$A8 then N:=7;

        if N=0 then
          begin
            Comm1.Readbuf(P.FMax,14);     //Value
            F:=P.FMax and $FFFF;
            Label1.Caption:=IntToStr(F);
          end;

        Last:= comm1.ReadBufUsed <=16; //Last value
        YS:= +RNull +YOffset.Position/1000;

       // YS:=YS* YSCale.position/1000;

        if N>0 then         //A7, A8  package process
          for i := 1 to N do
           begin
            Comm1.Readbuf(F,2);     //Word Value
            F:=F and $FFFF;

            if Last then Label1.Caption:=IntToStr(F);

            R:=m*(F-$8000);//half offset     R:=m*($7FF-F);

            //RAW display
            Val:=(R * 0.40+Val*0.60);  //LP
            LastVal:=R;
            R:=R-YS;//RNull-YShit;
            if Last and (abs(R-dis)>0.0008) then
                begin
                  Dis:=R;
                  Label2.Caption:=formatfloat('##0.000',dis);
                end;


           //filter
            LP1Val:=LP1Par1*LP1Val + LP1Par2*R;             //LP 1.st stage


            if cbLP1.Checked then LPVal:=LP1Val
                             else LPVal:=R;

           //scope
            Inc(scopep);
            if scopeP > 40000 then scopeP:=1;

            ScopeData[scopeP]:=350-Round(LPVal*6000); //tengely irány + lefelé
            ScopeData2[scopeP]:=0; //default

           if (RscopeP > 0) and (RscopeP < 40000) then Inc(RscopeP);


            label10.Caption:='FHist:'+formatfloat('##0.0000',FogHis);//IntToStr(RscopeP);

            // find min,max
             caSe FindSeq of
              0:
               begin //find max
                  if LPVal > FMax then
                    begin
                        FMax:=LPVal;              //Új max
                        MaxP:=scopeP;
                    end;

                  if LPVal < FMAx - FogHis then        //  0.004
                    begin
                       inc(FCnt);
                       lblCpF.Caption:=IntToStr(CiklusCnt)+'/'+LeftStr(IntToStr(FCnt)+' ',2);



                      //FogTetõ
                      if FMax>FMaxMax then FMaxMax:=FMax;
                      if FMax<FMaxMin then FMaxMin:=FMax;

                      FMaxLastY:=500-Round(FMax*5000);

                      ScopeData2[MaxP]:=1;//mark   MaxP

                      if FCnt>=(NFog) then
                        begin

                            inc(CiklusCnt);
                            FOGIni.WriteInteger('PRGPar','CiklusSzam',CiklusCnt);


                            lblCpF.Caption:=IntToStr(CiklusCnt)+'/'+LeftStr(IntToStr(FCnt)+' ',2);
                            FCnt:=0;

                            Ut:=  FMaxMax-FMaxMin;
                            lblNutes.Caption:= formatfloat('##0.0000',Ut);

                             if Ut>UMax then UMax:=Ut;
                             if Ut<UMin then UMin:=Ut;



                            if PlsClrDelta  then begin
                                  UMax:=Ut;
                                  UMin:=Ut;
                                  PlsClrDelta:=false;
                              end;

                            lblUMax.Caption:= formatfloat('##0.0000',UMax);
                            lblUMin.Caption:= formatfloat('##0.0000',UMin);
                            lblDutes.Caption:= formatfloat('##0.0000',UMax-UMin);

                            if log1.checked then Memo1.Lines.add(lblNutes.Caption);


                            D:=(GetTickCount-TFord)/1000;//secc
                            TFord:=GetTickCount;
                            lblSpR.Caption:= formatfloat('##0.0',D);      //SpR  Egy fordulat ideje (effektív mérési idõ)
                            lblRPM.Caption:= formatfloat('##0.0',60/D);   //RPM fordulat/perc


                            if  RscopeP<1 then inc(RscopeP)
                                          else RscopeP:=1;
                            FMaxMax:=-10;
                            FMaxMin:=+10;
                        end;

                      if cbPolarDiagram.Checked then
                        begin
                              if cbRepPolar.Checked then
                                begin
                                   if GotoFirst then
                                        begin
                                           GotoFirst:=false;
                                           PolarFOG(FMax+PolarNull,FCnt,NFog,false);
                                        end
                                        else
                                          PolarFOG(FMax+PolarNull,FCnt,NFog,true)
                                end
                                 else begin
                                    if FCnt=0 then  PG.Canvas.MoveTo(20,FMaxLastY);
                                    PG.Canvas.LineTo(20+FCnt*20,FMaxLastY);
                                 end;
                        end;

                      FMin:=10;
                      Inc(FindSeq);

                    end;
               end;

              1,2: begin //find min

                  if LPVal < FMin then
                      begin
                        FMin:=LPVal;     ///min követés fog kereséshez
                        MinP:=scopeP;
                      end
                    else
                      if LPVal > FMin +FogHis then      //fogköz min 0.004
                          begin
                            FMax:=-10;
                            ScopeData2[MinP]:=2;//
                            FindSeq:=0;
                          end;

                 end;
               else  FindSeq:=0;
            end;
           end;//For



     if (P.A56=$A6) then
          begin

              inc(FCnt);
              if FCnt>NFog then
                  begin
                    FCnt:=1;
                    Inc(ciklusCnt);
                    FOGIni.WriteInteger('PRGPar','CiklusSzam',CiklusCnt);

                    if FStart>0 then dec(FStart);

                    RefRPM(nil);
                  end;


              lblCpF.Caption:=IntToStr(CiklusCnt)+'/'+LeftStr(IntToStr(FCnt)+' ',2);

               //SubPixel = 0.5 *(PA-PC)/(PA-2*PB+PC)
              A:= (P.PA+P.PC)/2-P.PB;
              B:= (P.PC-P.PA)/2;
              C:=  P.PB;
              Max2:=(C-(B*B/4/A));
              R:=m*(Max2-$8000); //   R:=m*($7FF - Max2);

              LastVal:=R;
              R:=R-RNull;



              if R<Min then Min:=R;
              if R>max then Max:=R;

              if R<NMin then NMin:=R;
              if R>Nmax then NMax:=R;


              if FCnt=1 then
                  begin
                    Ut:=NMax-Nmin;
                    lblNUtes.Caption:= formatfloat('##0.0000',Ut);
                    if FStart>0 then
                        begin
                          UMax:=Ut;
                          UMin:=Ut;
                        end
                    else
                    begin
                        if (Ut>UMax) then UMax:=Ut;
                        if (Ut<Umin) then UMin:=Ut;
                        lblUMax.Caption:= formatfloat('##0.0000',UMax);
                        lblUMin.Caption:= formatfloat('##0.0000',UMin);
                        lblDutes.Caption:= formatfloat('##0.0000',UMax-UMin);
                    end;
                    NMax:=-1;NMin:=1;
                  end;


              lblUtes.Caption:= formatfloat('##0.000',Max-min);
              Label6.Caption:='M:'+ formatfloat('##0.000',Max)+' m:'+formatfloat('##0.000',min);


               if GotoFirst then
                    begin
                      PolarFOG(R,FCnt,NFog,false);     //move to
                      GotoFirst:=false;
                    end;
               PolarFOG(R,FCnt,NFog,true);      //lineTo


              label12.Caption:='Max:'+formatfloat('##0.0',Max2)+' PA:'+IntToStr(P.PA)+' PB:'+IntToStr(P.PB)+' PC:'+IntToStr(P.PC);

              Label2.Caption:=formatfloat('##0.0000',R);//lblSubPixel.Caption;

              if log1.checked then
                if cbSorszam.Checked then Memo1.Lines.add(Label2.Caption)
                                     else Memo1.Lines.add(lblCpF.Caption+#$9+Label2.Caption+#$9+lblFogtav.Caption);
          end;// A6



    if (P.A56=$A9) then
          begin
              F:=P.FMax and $FFFF;//
              R:=m*(F-$8000);     //FogMax
              FMaxLast:=R;

              F:=P.TMax and $FFFF;//F:=P.TMax and $FFFF;
              RMin:=m*(F-$8000);  //FogMin
              FMinLast:=RMin;

              LastVal:=FMaxLast;
              R:=R-RNull;
              Label2.Caption:=formatfloat('##0.000',R);

              RMin:=RMin-RNull;
              lblSubPixel.Caption:= formatfloat('##0.0000',Rmin);   //
              label12.Caption:='Fog min.:';

              if R<NMin then NMin:=R;
              if R>Nmax then NMax:=R;

              inc(FCnt);

      ///////////////////////
      ///
      ///
      ///
      ///



              if (ModeGroupe.ItemIndex=1) then
               begin
                  if cbAutoStart.Checked and    //autostart
                     not EgyciklusUtes and      //még nem fut
                     (TF>2000)  then            //fog szünet min 3 sec
                         EgyciklusUtes:=true;    // start ütésmérés


                    if not EgyciklusUtes then
                      begin
                       FCNt:=-EFog;//5;
                       lblUtes.Caption:='Start?';
                       exit;
                      end;
                    if Fcnt<1 then          //elõfutás
                          begin
                            lblUtes.Caption:='F:'+IntToStr(FCnt);
                            exit;
                          end;

                    if Fcnt=1 then
                          begin
                            NMax:=R;         //Elsõ fog
                            NMin:=R;

                          end;



                    FProfil[FCnt]:=R;  //

                    lblUMax.Caption:=formatfloat('##0.0000',NMax);
                    lblUMin.Caption:=formatfloat('##0.0000',NMin);
                    lblDutes.Caption:=formatfloat('##0.0000',NMax-Nmin);

                    if FCnt>=NFog  then            // egyfordulat
                        begin
                           Windows.Beep(800, 800);




                           Ut:=NMax-Nmin;
                           lblNUtes.Caption:= formatfloat('##0.0000',Ut);
                           if log1.checked then
                           begin
                               Memo1.Lines.add(lblNutes.Caption);
                               s:='';
                               for i:=1 to FCNt do s:=s+ formatfloat('##0.0000',FProfil[i])+#$9;
                               Naplo(lblNutes.Caption+#$9+lblUmax.Caption+#$9+lblUmin.Caption+#$9+'F:'+#$9+s);
                           end;
                           lblUtes.Caption:='F:'+IntToStr(FCnt);
                           NMax:=-1;NMin:=1;

                           Inc(ciklusCnt);
                           FOGIni.WriteInteger('PRGPar','CiklusSzam',CiklusCnt);


                           lblUtes.Caption:='Kész';
                           EgyciklusUtes:=false;
                           RefRPM(nil);
                        end else
                        begin
                            // RDiff :=abs((RDiff-R)*100000)+300;
                            // label2.Caption:=IntToStr(Round(Rdiff));

                            //  Windows.Beep(Round(Rdiff), 400);
                              RDiff:=R;
                           if odd(FCnt) then Windows.Beep(600, 300)
                              else Windows.Beep(400, 300);


                           lblUtes.Caption:='Mérés';
                        end;

                    R:=(R+POlarNull); //um

                    if cbPolarDiagram.checked then
                      begin
                        if GotoFirst then
                          begin
                            PolarFOG(R,FCnt,NFog,false);     //move to
                            GotoFirst:=false;
                          end;
                          PolarFOG(R,FCnt,NFog,true);      //lineTo

                      end;

                       lblCpF.Caption:=IntToStr(CiklusCnt)+'/'+LeftStr(IntToStr(FCnt)+' ',2);


                     if FCnt>=NFog  then FCnt:=EFog;

                      exit;

                end;
        ///
        ///
        ///
        ///
        ///
        //////////////////////////////////////////////////////////////////////////////




              if FCnt>NFog then
                  begin
                    FCnt:=1;
                    Inc(ciklusCnt);
                    FOGIni.WriteInteger('PRGPar','CiklusSzam',CiklusCnt);
                    if FStart>0 then dec(FStart);
                  end;

              lblCpF.Caption:=IntToStr(CiklusCnt)+'/'+LeftStr(IntToStr(FCnt)+' ',2);





              if FCnt=1 then
                  begin
                    Ut:=NMax-Nmin;
                    lblNUtes.Caption:= formatfloat('##0.0000',Ut);
                    if log1.checked then Memo1.Lines.add(lblNutes.Caption);
                    if FStart>0 then
                        begin
                          UMax:=Ut;
                          UMin:=Ut;
                        end
                    else
                    begin
                        if (Ut>UMax) then UMax:=Ut;
                        if (Ut<Umin) then UMin:=Ut;
                        lblUMax.Caption:=  formatfloat('##0.0000',UMax);
                        lblUMin.Caption:=  formatfloat('##0.0000',UMin);
                        lblDutes.Caption:= formatfloat('##0.0000',UMax-UMin);


                    end;
                    NMax:=-1;NMin:=1;

                    RefRPM(nil);

                  end;


              lblUtes.Caption:='-';
              Label6.Caption:='';
              R:=(R+POlarNull); //um

              if cbPolarDiagram.checked then
                begin
                    if GotoFirst then
                          begin
                            PolarFOG(R,FCnt,NFog,false);     //move to
                            GotoFirst:=false;
                          end;
                     PolarFOG(R,FCnt,NFog,true);      //lineTo

                end;
          end;// A9




     end;
     if cbDiagram.Checked and  (N>0) then PGScope(N);
    end;





function TFOG21.LastMax:real;  //
begin
  result:=FMaxLast*1000;//um
end;
function TFOG21.LastMin:real;
begin
    result:=FMinLast*1000;//um
end;

function TFOG21.AktVAl:real;    //um!!!
begin
    result:=LPVal*1000;//um
end;

function TFOG21.AktFogVAl:real;
 begin
    result:=LastVal*1000;//um
end;

procedure TFOG21.Naplo(es:string);
var
s:ansistring;
dt:string;
fh,i:integer;
begin
try
    dt:=ExtractFilePath(application.ExeName)+'Naplo.txt';
    if fileexists(dt)
      then fh:=fileopen(dt,fmopenWrite or fmShareDenyNone)
      else fh:= filecreate(dt);

    datetimetostring(dt,'yyyy.mm.dd hh:mm:ss'+#9,now);
    fileseek(fh,0,2);  //append
    s:=dt+es+ #13+#10;
    filewrite(fh,s[1],length(s));
  finally
    fileclose(fh);
  end;
end;


procedure TFOG21.RefRPM(Sender: TObject);
  var
   D:real;
 begin
    D:=(GetTickCount-TFord)/1000;//secc
    TFord:=GetTickCount;

    lblSpR.Caption:= formatfloat('##0.0',D);      //SpR  Egy fordulat ideje (effektív mérési idõ)
    lblRPM.Caption:= formatfloat('##0.0',60/D);   //RPM fordulat/perc

  end;







procedure TFOG21.Fzero(Sender: TObject);
begin
   lblCpF.Caption:='-';
   lblUtes.Caption:='-' ;Max:=-1.0;min:=1.0;;
   lblNUtes.Caption:='-';NMax:=-1.0;Nmin:=1.0;;

   lblUMax.Caption:='-';lblUMin.Caption:='-';   lblDutes.Caption:='-';
   UMax:=-1;
   UMin:=+1;
   PlsClrDelta:=true;

   FStart:=4;

   end;





procedure TFOG21.lblDutesDblClick(Sender: TObject);
begin
PlsClrDelta:=true;
end;




procedure TFOG21.cbRUNClick(Sender: TObject);
begin
   if (lblRUN.Color=clYellow)or (Sender=nil) then
    begin
      sendCMD('Pm1*');
      lblRUN.Color:=clLime;
      lblRUN.Caption:='RUN';
      btnRUN.Caption:='STOP';
    end

  else if lblRUN.Color=clLime then
    begin
      sendCMD('Pm0*');
      lblRUN.Color:=clYellow;
      lblRUN.Caption:='STOP';
      btnRUN.Caption:='START';
      exit;
    end;


end;

procedure TFOG21.LoadHWPar(Read:Boolean);
begin
     //KerekTipus.ItemIndex:=FOGIni.ReadInteger('KT','AktualisKerkekTipus',3);
 //    SectKey:='KT'+IntToStr(KerekTipus.ItemIndex);

      //ShowMessage('Load hw:'+lblkey.caption);
  //   Label23.Caption:='Err:000';
  //   if Read then
        begin


          // ShowMessage('Load hw:  1');

           edtLPPar.Text :=FOGIni.ReadString(lblkey.caption,'LP1Par1','0,998');
           edtFHist.Text :=FOGIni.ReadString(lblkey.caption,'FHist','0,004');
           cbLP1.Checked :=FOGIni.ReadBool(lblkey.caption,  'LPFilter',true);
           edt_m.Text:=FOGIni.ReadString(lblkey.caption,    'mSensor','1.000');
           edt_fog.Text:=FOGIni.ReadString(lblkey.caption,  'FogSzam','36');
           edt_elofutas.Text:=FOGIni.ReadString(lblkey.caption,'Elofutas','5');
           cbSLP.ItemIndex:= FOGIni.ReadInteger(lblkey.caption,'OptoLP',4);
          ///!!!! cbWDT.Checked := FOGIni.ReadBool(lblkey.caption,'OptoLPON',false);
           cbInverz.Checked:=FOGIni.ReadBool(lblkey.caption,'Inverz',false);
           cbLPFilter.Checked:= FOGIni.REadBool(lblkey.caption,'OptoLPON',true);
           SHist.Text:= FOGIni.ReadString(lblkey.caption,'OptoHist','0,010');
           cbCMDLog.Checked:=FOGIni.ReadBool(lblkey.caption,'CMDLogInverz',false);

    //       ShowMessage('Load hw:  2');


        end;


    edt_fogExit(nil);
    edt_elofutasExit(nil);
 end;

procedure TFOG21.DLoadSensor(Sender: TObject);
begin
   SendCMD('Pm0*');       //Stop
   SensorHist(nil);
   SensorLP(nil);
//!!!!   cbWDTClick(nil);
   cbInverzClick(nil);
   cbLPFilterClick(nil);
   SensorMODE(nil);
   cbRUNClick(nil);//
 end;

procedure TFOG21.SensorMODE(Sender: TObject);
begin

   if init and not (sender<>nil) then exit;

//    if Sender=nil then
//        begin
//            cbRUNClick(nil);//
//            exit;
//        end;

          if (ModeGroupe.ItemIndex=1) then
              begin
                SCMD:='PM4*';
                btnStartUtesMeres.Visible:=true;
                lblUtes.Caption:='Start?';
              end  else
              begin
                btnStartUtesMeres.Visible:=false;
                SCMD:='PM'+IntToStr( ModeGroupe.ItemIndex)+'*';
              end;
          if (length(SCMD)=4) then SendCMD(SCMD);

          if (ModeGroupe.ItemIndex>0)  then
            begin
              sleep(50);
              cbRUNClick(nil);//
            end;


end;



procedure TFOG21.SensorHist(Sender: TObject);
var
m:Real;
W:integer;
begin
   m:=Sen_m /30000;   //res = 1,35/30000 >> 0,000045mm

   SCMD:=SHist.Text;
   W:=Round(ToReal(SCMD)/m);

   if  W>30000 then exit;

   SCMD:='PH__';
   SCMD[3]:=AnsiChar(W and $FF);
   SCMD[4]:=AnsiChar((W shr 8) and $FF);

   SendCMD(SCMD);
   if Sender=nil then exit;

   SensorMODE(nil);  //refresh sensor

   FOGIni.WriteString(lblkey.caption,'OptoHist',SHist.Text);
end;

procedure TFOG21.SensorLP(Sender: TObject);
begin
    if init then exit;


   SCMD:='PL'+AnsiChar(strtoint(LeftStr(cbSLP.Items[cbSLP.ItemIndex],2)))+'*';
   SetLength(SCMD,4);
   SendCMD(SCMD);
   if Sender=nil then exit;

   SensorMODE(nil);  //refresh sensor

   FOGIni.WriteInteger(lblkey.caption,'OptoLP',cbSLP.ItemIndex);
 end;

procedure TFOG21.cbLPFilterClick(Sender: TObject);
begin
   if init then exit;

   if cbLPFilter.Checked then SCMD:='Pl1*'
                            else SCMD:='Pl0*';
   SendCMD(SCMD);

   if Sender=nil then exit;

   cbRUNClick(nil);//
   FOGIni.WriteBool(lblkey.caption,'OptoLPON',cbLPFilter.Checked);
end;

procedure TFOG21.cbInverzClick(Sender: TObject);
begin
  if init then exit;

  if cbInverz.Checked then SCMD:='PI1*'
                      else SCMD:='PI0*';
  SendCMD(SCMD);

  if Sender=nil then exit;

  cbRUNClick(nil);//

  FOGIni.WriteBool(lblkey.caption,'Inverz',cbInverz.Checked);

 end;



procedure TFOG21.cbWDTClick(Sender: TObject);
begin
    if init then exit;

    if cbWDT.Checked then SCMD:='PT1*'
                     else SCMD:='PT0*';
   SendCMD(SCMD);

   if Sender=nil then exit;

   cbRUNClick(nil);//


   FOGIni.WriteBool(lblkey.caption,'OptoWDT',cbWDT.Checked);
end;



procedure TFOG21.btnSaveToEEClick(Sender: TObject);
begin
   SCMD:='PWx*';   //write pars to sensor EE Rom
   SendCMD(SCMD);
   Sleep(100);
   cbRUNClick(nil);//
end;


procedure TFOG21.btnSenRd_mClick(Sender: TObject);
var
CMD:CMD10;
s:AnsiString;
c:integer;
begin
   // VrTimer1.Enabled:=false;
   try
   CompBusy:=true;
   sendCMD('Pm0*');
   sleep(20);
   sendCMD('Pm0*');
   Sleep(50);
   Comm1.PurgeRead;
   CMD.C1:='!';
   CMD.C2:='R';
   Comm1.WriteBuf(CMD.C1,10);

  //  COMMWr(CMD);
    Sleep(50);
    CMD.C1:='x';
    c:=Comm1.ReadBuf(CMD.C1,10);
    if (c=10) and (CMD.C2='m') then
       begin
            Sen_m:= CMD.m;//strToFloatP(s);
            edt_m.Text:=FloatToStr(Sen_m);
       end;


    Comm1.PurgeReadWrite;
   finally
     CompBusy:=false;//VrTimer1.Enabled:=true;
   end;

end;

procedure TFOG21.btnSenWr_mClick(Sender: TObject);
var
CMD:CMD10;
begin
  try
  CompBusy:=true;//VrTimer1.Enabled:=false;
  sendCMD('Pm0*');
  sleep(20);
  sendCMD('Pm0*');
  Sleep(50);
  CMD.C1:='!';
  CMD.C2:='W';
  CMD.m:=Sen_m;
  Comm1.WriteBuf(CMD.C1,10);
  Sleep(20);
  cbRUNClick(nil);//
  finally
   CompBusy:=false;
  end;
end;





procedure TFOG21.btnSnrClick(Sender: TObject);
begin
  try
  CompBusy:=true;//VrTimer1.Enabled:=false;
  sendCMD('Pm0*');
  sleep(20);
  sendCMD('Pm0*');
  Sleep(50);
  Comm1.PurgeRead;


  SCMD:='sW'+edtSNR.Text;
  SendCMD(SCMD);
  cbRUNClick(nil);//
  finally
   CompBusy:=false;
  end;
end;

procedure TFOG21.btmRdSnrClick(Sender: TObject);
var
s:AnsiString;
c:integer;
begin
  try
    CompBusy:=true;//VrTimer1.Enabled:=false;
    lblSNR.Caption:='- - -';
    sendCMD('Pm0*');
    sleep(20);
    sendCMD('Pm0*');
    Sleep(50);
    Comm1.PurgeRead;

    SendCMD('sRx*');
    Sleep(50);

    s:=Comm1.ReadText;
    lblSNR.Caption:=s;
    SBar.Panels[1].Text:='SNr:'+s;

    Comm1.PurgeReadWrite;
    cbRUNClick(nil);//

   finally
    CompBusy:=false;
  end;
end;

procedure TFOG21.btnDefClick(Sender: TObject);
begin
   SCMD:='PRD*';   //read default pars to sensor
   SendCMD(SCMD);
   cbRUNClick(nil);//
end;


procedure TFOG21.btnStartUtesMeresClick(Sender: TObject);
begin
FCnt:=-5;
EgyciklusUtes:=true;
lblUtes.Caption:='F:-5';
end;

procedure TFOG21.btnStClick(Sender: TObject);
var
S:string;
begin
  try
   CompBusy:=true;//VrTimer1.Enabled:=false;
   Sleep(30);
   SCMD:='Psx*';   //set
   SendCMD(SCMD);
   sleep(40);
   Comm1.PurgeReadWrite;

   SCMD:='Psx*';   //set
   SendCMD(SCMD);
   sleep(40);
   SCMD:='---------';
   Comm1.ReadBuf(St.A5 ,10);
   Comm1.PurgeReadWrite;

   if (St.St and Run)>0 then lblRUN.Color:=clLime
                        else lblRUN.Color:=clYellow;

   if (St.St and Run)>0 then s:=' RUN  '
                        else s:=' STOP ';

   if (St.St and WatchDog)>0 then s:=s+' WDT:ON  '
                             else s:=s+' WDT:OFF ';
   //  cbWDT.Checked:= (St.St and WatchDog)>0;

   if (St.St and Inverz)>0   then s:=s+' A/D:--- '
                             else s:=s+' A/D:+++ ';


   SBar.Panels[3].Text:='SensorSt /'+inttohex(St.St,2)+'/:'+s+' FHist:'+inttostr(St.FHist)+', LP:'+inttostr(St.LPN);

   finally
    CompBusy:=false;//VrTimer1.Enabled:=true;
   end;
end;



procedure TFOG21.btnReadFromEEClick(Sender: TObject);
begin
   SCMD:='PRE*';   //read pars from EE Rom to sensor
   SendCMD(SCMD);
   sleep(100);
   cbRUNClick(nil);//
end;


procedure TFOG21.sendCMD(CMD:AnsiString);
var
c1,c2:integer;
begin

   c1:=Comm1.WriteBuf(CMD[1],4);
   Sleep(50);

  if cbCMDLog.Checked then   Memo1.Lines.Append('CMWr:'+CMD+' C1:'+IntToStr(c1));
 end;



procedure TFOG21.ButtonOpenClick(Sender: TObject);
var
s:ansistring;
c:integer;
TEn:Boolean;
begin
  try
      //TEn:= VrTimer1.Enabled;

      while CompBusy do  ;


      CompBusy:=true;


      SBar.Panels[0].Text:='HW:';
      SBar.Panels[1].Text:='SNr:';
      if Comm1.Active then  Comm1.Close;


      Memo1.Lines.Append('port:'+Comm1.DeviceName);


      try
         Sleep(30);
         Comm1.Close;
      finally  end;

      Sleep(100);

      Comm1.Open;
      c:=5;
      Comm1.CTS;       //port ellenõrzés
      while (c>0) and not (GetLastError=0) do
       begin
          Comm1.Open;
          Sleep(100);
          Dec(c);
          Comm1.CTS;       //port ellenõrzés
       end;




      if GetLastError=0
            then begin
               //   ModeGroupe.ItemIndex:=0;

                  Sleep(50);
                  Comm1.WriteText('F0F0');

                  Sleep(50);
                  Comm1.WriteText('F0F0');
                  Sleep(50);
                  Comm1.PurgeRead;


                  Comm1.WriteText('vvvv');
                  Sleep(50);
                  s:=Comm1.ReadText;
                  SBar.Panels[0].Text:='HW: '+s;

                  Comm1.WriteText('sRx*');
                  Sleep(50);

                  s:=Comm1.ReadText;
                  SBar.Panels[1].Text:='SNr:'+s;


                  Comm1.PurgeReadWrite;


                  //cbInverzClick(nil);Sleep(20);
                  //cbLPFilterONClick(nil);Sleep(20);


                 //{if checked}
                  btnSenRd_mClick(nil);

               //   ModeGroupe.ItemIndex:=4;
                 {$IFDEF  LPD_2FogMan}
               //     ModeGroupe.ItemIndex:=3;
                 {$ENDIF}
               //   SensorMODE(ModeGroupe);


                  //cbRUNClick(nil);
                //  Sleep(20);


            end
            else
            begin
              SBar.Panels[0].Text:='HW: '+inttostr(GetLastError);
              Comm1.Close;
            end;

  finally
  CompBusy:=false;// VrTimer1.Enabled:=TEn;
  end;
end;



procedure TFOG21.cbDiagramClick(Sender: TObject);
begin
cbPolarDiagram.Checked:=false;
end;




procedure TFOG21.cbRDisplayClick(Sender: TObject);
begin
  Panel1.Visible:=cbRDisplay.Checked;
  if init or (Sender=nil) then exit;
  FOGIni.WriteBool(lblkey.caption,'CMDLogInverz',cbCMDLog.Checked);
end;



procedure TFOG21.cbSLPKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
Key:=0;
end;



procedure TFOG21.cbPolarDiagramClick(Sender: TObject);
begin
  cbDiagram.Checked:=false;
  RscopeP:=0;

  btnInitPolarClick(nil);
end;

procedure TFOG21.ButtonCloseClick(Sender: TObject);
begin
  if Comm1.Active then
  begin
    try
     CompBusy:=true;
     sendCMD('Pm0*');
     sleep(20);
     sendCMD('Pm0*');
     sleep(20);
     sendCMD('PM0*');
     sleep(20);
     sendCMD('PM0*');
     sleep(20);

     ModeGroupe.ItemIndex:=0;
     SensorMODE(ModeGroupe);    //STOP szenzor
     finally
      Comm1.Close;
      CompBusy:=false;
     end;
  end;
  SBar.Panels[0].Text:='HW: ';
end;




procedure TFOG21.PGScope(N: Integer);
var
x,y,z,xA,W,um,y0,xL,mark:integer;
YSc:real;
begin




    if  not( cbDiagram.Checked or cbPolarDiagram.Checked  )then exit;


         with PG.Canvas do
                       begin
                            W:=Width;
                            y0:=350;
                            Brush.Style:=bssolid;//bsClear;
                            Brush.Color:=clCream;
                            FillRect(Rect(0,0,Width,Height));
                            Brush.Style:=bsClear;
                            Pen.Style := psSolid;

                            Pen.Color:=clBlack;//SkyBlue;//Red;   //
                            um:=0;
                            while um<=50 do
                              begin
                                x:=um*6;
                                y:=Round(-x+y0);
                                TextOut(5,y-20,IntToStr(um));
                                MoveTo(0,y); LineTo(Width,y);   //+10um

                                y:=Round(x+y0);
                                TextOut(5,y-20,IntToStr(-um));
                                MoveTo(0, y); LineTo(Width, y);   //-10um

                                if Pen.Color=clSilver then   Pen.Color:= clSkyBlue
                                                      else   Pen.Color:= clSilver;

                                um:=um+5;
                            end;


                            Pen.Color:=clBlue;

                            MoveTo(0,350);

                            if N=-1 then  exit;



                            z:=scopeP;




                            if N=1 then
                               begin
                                MXScale:=XScale.Position/100 *5;
                                W:= round(Width / mxScale);
                                if W>40000 then W:=40000;

                                for x := 1 to W-2 do   //  200
                                  begin
                                    dec(z); if z<1 then z:=40000;
                                    y:=Round(ScopeData[z]*MYScale) +YOffset.Position;




                                    xA:=Round(x*mxScale);

                                    LineTo(xA,y);
                                    if ShowMinMax.Checked and (ScopeData2[z]<>0) then
                                      begin
                                        Pen.Color:=clRed;
                                        Ellipse(xA+6, y+6, xA-6, y-6);
                                        Pen.Color:=clBlue;
                                      end;
                                  end;
                                end


                            else
                            begin
                              MXScale:=power(2,XScale.Position/100)/100;     //   Power(2,
                              W:= round(Width / mxScale);
                              if W>40000 then W:=40000;

                              Mark:=0;
                              for x := 1 to W-2  do
                                begin
                                    dec(z); if z<2 then z:=40000;
                                    xA:=Round(x*mxScale);//
                                    if ShowMinMax.Checked and (ScopeData2[z]>0) then mark:=ScopeData2[z];
                                    if xA<>xL then
                                        begin
                                            xL:=xA;
                                            //y:=ScopeData[z]+YOffset.Position;
                                             y:=Round(ScopeData[z]*MYScale) +YOffset.Position;


                                            LineTo(xA,y);
                                            if ShowMinMax.Checked and ({ScopeData2[z]}mark>=1)  then
                                                begin

                                                    case mark of
                                                      1:  Pen.Color:=clRed;
                                                      2:  Pen.Color:=clGreen;
                                                      3:  Pen.Color:=clWebPink;
                                                      4:  Pen.Color:=cllime;
                                                    end;


                                                    mark:=0;
                                                    Pen.Width:=2;
                                                    Ellipse(xA+6, y+6, xA-6, y-6);
                                                    Pen.Width:=1;
                                                    Pen.Color:=clBlue;
                                                end;
                                        end;

                                end;



                            end;
                       end;

end;




procedure TFOG21.PGMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
MX:=x;
MY:=y;
end;

procedure TFOG21.PGMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
Dist:integer;
begin
  try
  if cbPolarDiagram.Checked then
      begin
           Dist:=Round(sqrt((Mx-x)*(Mx-x)+(My-y)*(my-y))/0.2/dR);
           lblDist.Caption:='R:'+IntToStr(Dist);
      end
      else lblDist.Caption:='Y:'+IntToStr(Round(MYScale*(MY-y)/6));


  finally

  end;
end;


procedure TFOG21.Edit1Exit(Sender: TObject);
var
mm:real;
s:ansistring;
begin

Inc(fcnt);
if FCnt>=(NFog) then    fcnt:=1;
//s:=edit1.Text;
 mm:=toReal(s);

PolarFOG(mm,FCnt,NFog,true);


end;




procedure TFOG21.PolarFOG(V:Real;n,FN:integer;LineTo:Boolean);
var
m,Fi,x,y:real;
x0,y0:integer;
begin

  m:=200*dR*MYScale;//5000* 15/25;
  if FN>0 then   Fi:=n*2*pi/FN //szög
          else   Fi:=0;
  Fi:=Fi-pi/2;

  x:=m* V * cos(Fi);
  y:=m* V * sin(Fi);

  x0:=OrigoX+round(x);
  y0:=OrigoY+round(y);


  if LineTo then  PG.Canvas.LineTo(x0,y0)
            else  PG.Canvas.MoveTo(x0,y0);
end;















procedure TFOG21.XPosChange(Sender: TObject);
begin
if ModeGroupe.ItemIndex=0 then
begin
 scopeP:=XPos.Position;
 PGScope(7);

end else
begin
////    POlarNull:= 0.03000*(XPos.Position/XPos.Max);//-//FMaxMax;//0.03-NMin;//-//FMaxMax;
end;

end;

procedure TFOG21.XScaleChange(Sender: TObject);
begin
  case  ModeGroupe.ItemIndex of
     0: PGScope(7);
     2: MXScale:=power(2,XScale.Position/100)/5;
     3: MXScale:=power(2,XScale.Position/100)/100;
  end;
end;

//procedure TFOG21.XTest(Sender: TObject);
//begin
//
//
// label23.Caption:=IntToStr(ScopeData[0]);
// if lblKey.Caption='FSEN1' then  ScopeData[0]:=100;
// if lblKey.Caption='FSEN2' then  ScopeData[0]:=200;
//
// label25.Caption:=IntToStr(ScopeData[0]);
//
// end;

procedure TFOG21.YOffsetChange(Sender: TObject);
begin
if ModeGroupe.ItemIndex=0 then PGScope(7);

end;

procedure TFOG21.YSCaleChange(Sender: TObject);
begin
MYScale:= (1000-YSCale.position)/1000;
lblDmcStatic.Caption:=formatfloat('0.00',MYScale);
end;

procedure TFOG21.FOGProc(Sender: TObject);
begin
//     if DMCPanel.Visible then
       try
        if  Comm1.active then
            begin
              Comm1.CTS;       //port ellenõrzés
              if (GetLastError=0)
              then
                begin
                  FOGPanelColor:=clLime;
                  Label17.Caption:='rxpuff:'+IntToStr(Comm1.ReadBufUsed);

                  lblTime.Caption:=FormatDateTime('yyyy.mm.dd hh:mm:ss',now);

                  if comm1.ReadBufUsed >=16 then
                      begin
                        //  lblDMC.Color:= clOlive;
                        //  DMC2.color:=clOlive;
                        Comm1RxChar(Sender,0);
                       end;
                end;
            end ;
//            else
//             begin
//              FOGPanelColor:=clRed;
//              if OpenPort>0 then
//                 begin
//                    Dec(OpenPort);
//                    if (OpenPort=0) and (EditDevName.ItemIndex>-1) then   ButtonOpenClick(nil);
//                 end;
//             end;
      except;end;






end;

procedure TFOG21.CloseForm(Sender: TObject; var Action: TCloseAction);
begin
 ButtonCloseClick(nil);
end;





procedure TFOG21.edtFHistExit(Sender: TObject);
var
p:real;
s:AnsiString;
begin


s:=edtLPPar.Text;
p:=ToReal(s);
edtLPPar.Text:=s;

if p>1 then edtLPPar.Color:=clyellow
  else
  begin
      edtLPPar.Color:=clLime;
      LP1Par1:=p;
      LP1Par2:=1-p;
  end;

s:=edtFHist.Text;
FogHis:=ToReal(s);
edtFHist.Text:=s;

if (FogHis>0.2)or (FogHis<0.00001) then edtFHist.Color:=clyellow
              else edtFHist.Color:=clLime;

 //ShowMessage('xexit:'+lblkey.caption);

if sender=nil then exit;

FOGIni.WriteString(lblkey.caption,'LP1Par1',edtLPPar.Text);  //      +IntToStr(KerekTipus.ItemIndex)
FOGIni.WriteString(lblkey.caption,'FHist', edtFHist.Text);
FOGIni.WriteBool(lblkey.caption,  'Inverz',cbInverz.Checked);
FOGIni.WriteBool(lblkey.caption,  'LPFilter',cbLP1.Checked);



end;

procedure TFOG21.edt_elofutasExit(Sender: TObject);
begin
  try
    EFog:=StrToInt(edt_elofutas.Text);
  except
    EFog:=5;
    edt_elofutas.Text:='5';
  end;
  if Sender=nil then exit;
  FOGIni.WriteString(lblkey.caption,'Elofutas',edt_elofutas.Text);
  FOGIni.WriteString(lblkey.caption,'Elofutas',edt_elofutas.Text);   //     +IntToStr(KerekTipus.ItemIndex)
end;

procedure TFOG21.edt_fogExit(Sender: TObject);
begin
  try
    NFog:=StrToInt(edt_fog.Text);
  except
    NFog:=36;
    edt_fog.Text:='36';
  end;
  if Sender=nil then exit;
  FOGIni.WriteString('PRGPar','fogSzam',edt_fog.Text);
  FOGIni.WriteString(lblkey.caption,'fogSzam',edt_fog.Text);  //    +IntToStr(KerekTipus.ItemIndex)
end;


procedure TFOG21.edt_mExit(Sender: TObject);
var
  s:ansistring;
begin
try
  s:=edt_m.Text;
  Sen_m:=toreal(s);//strToFloatP(s);
  edt_m.Text:=s;

except
  Sen_m:=1.0;
  edt_m.Text:='1,0000';
end;
  if Sender=nil then exit;
  FOGIni.WriteString('PRGPar','mSensor',edt_m.Text);

  FOGIni.WriteString(lblkey.caption,'mSensor',edt_m.Text);      // +IntToStr(KerekTipus.ItemIndex)

end;





procedure TFOG21.btnFogNullClick(Sender: TObject);
begin
  POlarNull:=0.03-NMin;//-//FMaxMax;
 // FCnt:=0;
end;

procedure TFOG21.btnFogStartClick(Sender: TObject);
begin
FCnt:=EFog;//0;



 Windows.Beep(600, 300);
end;

procedure TFOG21.btnInitPolarClick(Sender: TObject);
var
c,x,y:integer;//  x0,y0,

begin

  GotoFirst:=true;


  with PG.Canvas do
  begin

    Brush.Style:=bssolid;//bsClear;
    Brush.Color:=clCream;
    FillRect(Rect(0,0,Width,Height));
    Brush.Style:=bsClear;
    Pen.Style := psSolid;



    Pen.Color:=clSkyBlue;


   c:=dR;   //50
   while c<=500 do
     begin
        Ellipse(OrigoX-c, OrigoY-c, OrigoX+c,OrigoY+c);
        c:=c+dR;
        if Pen.Color=clSkyBlue then Pen.Color:=clSilver
                               else Pen.Color:=clSkyBlue;
     end;


   Pen.Color:=clSkyBlue;

   for c := 1 to NFog do                   //37
           begin
              PolarFOG(0.005,c,NFog,false);
              PolarFOG(2.50/dr,c,NFog,true);
           end;


   Pen.Color:=clRed;  Pen.Width:=2;
   TextOut(OrigoX,OrigoY,'10 um');  // /div
   MoveTo(OrigoX,OrigoY); LineTo(OrigoX+dR+dR,OrigoY);    //  50

   Pen.Width:=1; Pen.Color:=clBlack;

   MoveTo(OrigoX,OrigoX);

  end;


end;

procedure TFOG21.btnNullClick(Sender: TObject);
begin
RNull:=LastVal;
YOffset.Position:=0;
Label2.Caption:='-';
end;







procedure TFOG21.Button1Click(Sender: TObject);
begin

  Memo1.SelectAll;
  Memo1.CopyToClipboard;

  if (Sender=ctrlAC) then exit;

  Memo1.Lines.Clear;
  Fzero(nil);
end;



end.
