unit FTUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Grids, ImgList, jpeg,
  ExtCtrls, Menus, ActnList,
  Buttons, ToolWin,  SDL_rchart, formula, strutils,EZCrypt;

const
  RowCnt=99;

type
  TFTForm = class(TForm)
    PageControl1: TPageControl;
    TabSheet5: TTabSheet;
    Panel1: TPanel;
    Sheet: TStringGrid;
    Excel: TArtFormula;
    PJTest: TTabSheet;
    Label30: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Memo1: TMemo;
    Label4: TLabel;
    edtPRG: TMemo;
    btnPRG: TButton;
    ArtP2: TArtFormula;
    btnFN1: TButton;
    lblTime: TLabel;
    cbNaplo: TCheckBox;
    btnFN2: TButton;
    Label8: TLabel;
    ftext: TComboBox;
    edtFN1: TComboBox;
    lblVal: TLabel;
    lblVal2: TLabel;
    RChart1: TRChart;
    Label5: TLabel;
    lblFile: TLabel;
    btnClearLog: TButton;
    btnSPRandom: TButton;
    btnSinus: TButton;
    edtSinus: TEdit;
    btnMentes: TButton;
    btnBetoltes: TButton;
    Memo2: TMemo;
    btnMem2: TButton;
    edtFeldolgoz: TComboBox;
    btnFeldolg: TButton;
    Label6: TLabel;
    edtFN2: TComboBox;
    btnMeresTest: TButton;
    btnRandomSP: TButton;
    Dec4: TCheckBox;
    btnKalibralas: TButton;
    btnDelLine: TButton;
    lblLine: TLabel;
    TabSheet1: TTabSheet;
    Panel2: TPanel;
    SelSPV: TRadioGroup;
    Label9: TLabel;
    edtY0: TEdit;
    Label10: TLabel;
    edtDY: TEdit;
    lblSPV: TLabel;
    edtSa: TEdit;
    cbClearGraf: TCheckBox;
    btnChart: TButton;
    Button4: TButton;
    Label7: TLabel;
    GroupBox1: TGroupBox;
    lblMx: TLabel;
    lblY: TLabel;
    cbLegfelul: TCheckBox;
    btnAutKalib: TButton;
    Label11: TLabel;
    btnGAP: TButton;
    cbBorda: TCheckBox;
    btnInsertRow: TButton;
    Button5: TButton;
    Button6: TButton;
    btnGetNames: TButton;
    Panel3: TPanel;
    Label12: TLabel;
    Button7: TButton;
    Button8: TButton;
    Button9: TButton;
    Label13: TLabel;
    cbAutoDiag: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure RightIndMouseDown(Sender: TObject; Button: TMouseButton;  Shift: TShiftState; X, Y: Integer);
    procedure RightIndMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure SheetClick(Sender: TObject);
    procedure ftextKeyPress(Sender: TObject; var Key: Char);
    procedure SheetKeyPress(Sender: TObject; var Key: Char);
    procedure SheetKeyDown(Sender: TObject; var Key: Word;   Shift: TShiftState);
    procedure ExcelGetVarsCount(Vname: String; var count: Integer;  wantnumber: Boolean);
    procedure ExcelGetVarValue(Vname: String; n: Integer;var DResult:double ; var Val: String; wantnumber: Boolean);
    procedure SheetDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure SheetDblClick(Sender: TObject);
    procedure P_fillClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure P_SaveSheetClick(Sender: TObject);
    procedure P_LoadSheetClick(Sender: TObject);
    procedure P_eval(Sender: TObject);
    procedure P_clearSheet(Sender: TObject);
    procedure P_GetVal(Vname: string; n: Integer;  var DResult:double; var Val: string; wantnumber: Boolean);
    procedure P_GetVarCount(Vname: string; var count: Integer; wantnumber: Boolean);
    procedure btnChartClick(Sender: TObject);
    procedure cbClearGrafClick(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure btnClearLogClick(Sender: TObject);
    procedure SelSPVClick(Sender: TObject);
    procedure SPRandom(Sender: TObject);
    procedure btnSinusClick(Sender: TObject);
    procedure btnMentesClick(Sender: TObject);
    procedure btnBetoltesClick(Sender: TObject);
    procedure ftextEnter(Sender: TObject);
    procedure InitFormula(Sender: TObject);
    procedure MeresTest(Sender: TObject);
    function  ReadTableRC(CR:String):String;
    procedure P_DeleteLine(Sender: TObject);

    procedure KalibralasNull(Sender: TObject);
    procedure SPNull(Sender: TObject);
    procedure RChart1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure cbLegfelulClick(Sender: TObject);
    procedure AutKalibralas(Sender: TObject);
    procedure btnGAPClick(Sender: TObject);
    procedure btnInsertRowClick(Sender: TObject);
    procedure btnGetNamesClick(Sender: TObject);
    procedure btnP100umClick(Sender: TObject);
    procedure RChart1DblClick(Sender: TObject);

    function strToFloatP(s:string):Real;
    procedure Y1AVG(Sender: TObject);

    procedure CopyToArchive(SourceFile,SubDir:string);

  private
    FFileName: string;
    FDragOfs: Integer;
    FDragging: Boolean;
    rangename : string;
    range : array of string;

  public
    { Public declarations }
   formulas : array [1..26] of array [1..RowCnt] of ansistring;      //  64
   Run, debug, wait, gotoline : boolean;
   path, callback : string;
   line : integer;
   ERow,ECol:integer;
   eleresi_ut:AnsiString;
   Formula_txt:Boolean;

   procedure PreProc;
   procedure Eval;
   property FileName : string read FFileName write FFileName;

   function Kalibral:boolean;
   function KaliTest(sx:integer;Etures:real):boolean;   //

  end;

var
 FTForm: TFTForm;

 SFTabla : array [0..301] of array [0..301] of double;
 Wind:array[0..300] of double;

 First:boolean=true;
 VarCnt:integer;
 SensorNr: integer;
 SourceIdx:integer=1;
 DestIdx:integer=1;
 mx:integer=100;
 Decimal:integer=3;
 ERowCount:Integer=20;
 Rajzszam:string='Demo';

 const
 SPV:string='SPV';
 implementation

uses formMain;

{$R *.dfm}
{$POINTERMATH ON}



function TFTForm.strToFloatP(s:string):Real;
begin
 Result:= strToFloat(StringReplace(s,'.',',',[rfReplaceAll]));
end;


procedure TFTForm.Y1AVG(Sender: TObject);
var
c,Sa:integer;
d:double;
begin
    if mx<1 then   exit;

    Sa:=strtoint(edtSa.text);
    case SelSPV.ItemIndex of
      1:Sa:=Sa+50;  //P szenzor
      2:Sa:=Sa+100; //V szenzor
    end;


    d:=0;
    for c:=1 to mx do
        d:=d+ (SFTabla[Sa,c]*1000);
    d:=d/mx;

    edtY0.Text:=IntToStr(Round(d));
    btnChart.Click;
end;

function TFTForm.Kalibral:boolean;
begin
 FTForm.btnKalibralas.Click;
 FTForm.Eval;
 result:=true;
end;

function TFTForm.KaliTest(sx:integer;Etures:real):boolean;   //
var
TempK1:Real;
begin
  try
    TempK1:=strToFloatP(Sheet.cells[3,sx])-strToFloatP(formulas[6,sx]); //kalib  M-Korr0
    Result:=Abs(TempK1)<= Etures;   // eredmény - Korr0
  except
    Result:=true;
  end;
end;

procedure TFTForm.AutKalibralas(Sender: TObject);
var
Korr1:real;
i:integer;
begin
  for i:=1 to Sheet.Rowcount - 1 do
//      if length(formulas[6,i])>0 then
      if length(formulas[5,i])>0 then        //2024.07.12
        begin

           try Korr1:= - (strToFloatP(Sheet.cells[3,i])-strToFloatP(formulas[6,i])); //kalib  M-Korr0
             except;
              Korr1:=0;
              formulas[6,i]:= Sheet.cells[3,i];
             end;

           formulas[7,i]:=FloatToStrF(Korr1, ffFixed, 8, 4); //kalib

           frmMain.etabla.cells[12,i] := formulas[7,i];
        end;
 FTForm.Eval;
 formMain.copyVals(nil);
end;




procedure TFTForm.KalibralasNull(Sender: TObject);
var
i:integer;
begin
  for i:=1 to Sheet.Rowcount - 1 do
   //   if length(formulas[6,i])>0 then
     if length(formulas[5,i])>0 then       //2024.07.12
       begin
           formulas[6,i]:=Sheet.cells[3,i];  //mért átmásolása
           formulas[7,i]:=FloatToStrF(0.0,ffFixed,8,4);  //kalib 2 nullázása

           frmMain.etabla.cells[11,i] := formulas[6,i];
           frmMain.etabla.cells[12,i] := formulas[7,i];
        end;

 FTForm.Eval;
 formMain.copyVals(nil);

 //P_SaveSheetClick(sender);      //tábla mentés

end;

procedure TFTForm.RChart1DblClick(Sender: TObject);
begin
  RChart1.ClearGraf;
  RChart1.ShowGraf;
end;

procedure TFTForm.RChart1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
y2,x0:real;
begin
with RChart1 do
begin
  y:=y-MarginTop;
  y2:=(Scale1Y.RangeHigh-Scale1Y.RangeLow)/2 - y * (Scale1Y.RangeHigh-Scale1Y.RangeLow)/(height-MarginTop-MarginBottom);

  x:=x-MarginLeft;
  x0:= x * 100/(width-MarginLeft-MarginRight);


end;



Lbly.Caption:='um:'+inttostr(round(y2)) ;
lblMx.Caption:='Mx:'+inttostr(Round(x0*3));
end;

function  TFTForm.ReadTableRC(CR:string):String;
begin                          //A....Z
 CR:=uppercase(CR);
 Result:=sheet.Cells[ord(CR[1])-$40,strtoint(midstr(CR,2,10))];
end;

function myutesP(var Calc : TFormulaCalc):TCalcItem;
var
  utesSzamolt:double;
begin
  utesSzamolt:=333.4;
  setN(result,utesSzamolt);
end;

function myTestP(var Calc : TFormulaCalc):TCalcItem;
var
  utesSzamolt:double;
begin
  utesSzamolt:=Calc.ItemN[1]*Calc.ItemN[2];        // utesSzamolt:=333.4;
  setN(result,utesSzamolt);
end;

function myDiaSS(var Calc : TFormulaCalc):TCalcItem;
begin
if FTForm.cbNaplo.checked then
     begin
        FTForm.Label2.Caption:=Calc.ItemS[0]+' ' +Calc.ItemS[1]+' ' +Calc.ItemS[2]+' ' +Calc.ItemS[3]+' ' + Calc.ItemS[4]+' '+ Calc.ItemS[5];//+' '+ Calc.ItemS[7];
        FTForm.Memo1.Lines.Append('Senzor:'+{Calc.ItemS[2])+} '  $i:' +floattostr(Calc.ItemN[1])+'  val:' + floattostr(Calc.ItemN[0]));
     end;
end;



function Comment(var s : string; rd:integer;var com:integer):boolean;
begin
//  //komment kiszedés
  if (s[rd]='{') then com:=com or 1 else
  if (s[rd]='}') then begin inc(rd);com:=com and $02 end else
  if (s[rd]='/') and (s[rd+1]='/') then com:=com or $2 else
  if (s[rd]=#13)or (s[rd]=#10)  then  com:=com and $1;
  result:=com>0;
end;


//PreProc

function myProcs(var s : string):string;
var
rd,pSen,p,L0:integer;    //  ,wr,     ,pC1,pC2
cmd,su:string;
com:integer;
clast:char;
begin
 with FTForm  do
try
  su:=s;
//  wr:=0;
  com:=0;
  su:='';
  clast:=#0;

  //2022.08.03. -----------------------------
  rd:=pos(#13+#10+'END'+#13+#10,uppercase(s));
  if rd>1 then SetLength(s,rd+6);
  //-----------------------------------------



  for rd := 1 to length(s) do       //comment szûrés
     if not comment(s,rd,com)then
      if not ((clast=#10) and ((s[rd]=#13) or (s[rd]=#10))or (s[rd]=#0))
        then  begin
          clast:=s[rd];
          su:=su+clast;
      end;
  s:=su;   //
  su:=uppercase(s);

  rd:=1;
  cmd:='';
  while (rd<length(s)) do
      begin
        pSen:=pos('SENSOR',su);
        if pSen<1 then begin
              for rd:=rd to length(s) do
                    cmd:=cmd+s[rd];  //nincs töb sensor, másolás végig
              end
           else begin
              su[pSen]:='s';   //már nem fogja megtalálni

              for rd:=rd to pSen-1 do
                 if not ((clast=#10) and ((s[rd]=#13) or (s[rd]=#10))) then
                    begin
                       clast:=s[rd];
                       cmd:=cmd+clast;     //másolás SENSOR-ig
                    end;
              cmd:=cmd+'for $idx:=1;$idx<301;$idx++ do'+#13+#10+' SCOPY'+s[rd+6]; //SPV    !!!!! idx:=1????;
              rd:=rd+7; // S,P,V - remutat

              for rd:=rd to length(s) do
                begin
                   cmd:=cmd+s[rd];
                   if s[rd]=',' then break;
                end;

              cmd:=cmd+'$idx';

              for rd:=rd to length(s) do
                begin
                   cmd:=cmd+s[rd];  //maradék másolás
                   if s[rd]=#10 then break;
                end;
              cmd:=cmd+'endfor; '+#13+#10;
              clast:=#10;
          end;// SENSOR
     end;

     if pos('BEGIN',su)<1 then cmd:=' begin '+#13+#10+cmd+#13+#10+' end ';

     Memo2.Lines.Clear;
     Memo2.Lines.Add(cmd);

     Result:=ArtP2.ComputeStr(cmd);

     except
       on E: Exception do
          begin
          L0:=0; p:=1;
           while (L0 < ArtP2.ErrLine+2)  do
              begin
                inc(p);
                if s[p]=#13  then inc(L0);
                if s[p]=#10  then inc(L0);
                if s[p]=#9   then inc(L0);
                if s[p]=#0   then inc(L0);
               end;

            su:= LeftStr(s,p);

            su:=E.Message+#13+#13+su+#13+
            ' line:'+inttostr(ArtP2.ErrLine)+'  pos.:'+inttostr(ArtP2.ErrPos)+#13+#13+
            ' Find the errors in the last 3 lines!!!'+#13;
            //

            Application.MessageBox(pchar(su),'Error',mb_iconstop);
            Memo1.Lines.Append(su+#13);
          end;
 end;

end;

//
function mySCopy(var Calc : TFormulaCalc):TCalcItem;
//var
begin

end;

// copy Sensor to Virtual sensor
function myCopyF(var Calc : TFormulaCalc):TCalcItem;
var
  Sa,idx,test:integer;     //   ,Last
begin
  Sa:= Trunc(Calc.ItemN[2]);     //FN Szenzor nr
  idx:=Trunc(Calc.ItemN[1]);
  test:=Trunc(Calc.ItemN[0]);

  SourceIdx:=idx;

  if (Sa>200)or (Sa<0) then  raise Exception.Create('E3: SPF index error (0~200):'+Calc.ItemS[2]+Calc.ItemS[1]+','+Calc.ItemS[0]);

  SFTabla[Sa,Idx]:=Calc.ItemN[0];

  FTForm.lblVal2.caption:=' Copy OK ';
  if FTForm.cbNaplo.checked then
       begin
        FTForm.Memo1.Lines.Append('    SET SNr:'+inttostr(Sa)+' Idx:'+inttostr(Idx)+'  '+'  Item0:'+Calc.ItemS[0]+'  ' +FTForm.lblVal.caption);
      end;
end;
function myCopyS(var Calc : TFormulaCalc):TCalcItem;
begin
//  Calc.ItemN[1]:=1;
  Result:=myCopyF(Calc);         //SSen
end;
function myCopyP(var Calc : TFormulaCalc):TCalcItem;
begin
  //Calc.ItemN[1]:=1;
  Calc.ItemN[2]:=50+Calc.ItemN[2];         //PSen
  Result:=myCopyF(Calc);
end;
function myCopyV(var Calc : TFormulaCalc):TCalcItem;
begin
 // Calc.ItemN[1]:=1;
  Calc.ItemN[2]:=100+Calc.ItemN[2];        //VSen
  Result:=myCopyF(Calc);
end;


 // Shift Sensor to Virtual
function myShiftF(var Calc : TFormulaCalc):TCalcItem;
var
  Sa,//Sb,
  sh,
  k,d,
  test:integer;     //   ,Last
begin

  Sa:= Trunc(Calc.ItemN[1]); //Source, Dest Szenzor nr
  sh:= Trunc(Calc.ItemN[0]);  //shift

  if ((Sa>200)or (Sa<0))
      then
       raise Exception.Create('E7: SPF index error (0~200): Sensor:'+Calc.ItemS[1]+', shift:'+Calc.ItemS[0]);

  if (sh<0) then
      begin
         for k := 1 to 300 do
            begin
                d:=k+sh;
                if ((d>0)and(d<300)) then
                  begin
                   SFTabla[Sa,d]:=SFTabla[Sa,k];
                   SFTabla[Sa,k]:=0;;
                  end;
            end;
      end;

   if (sh>0) then
      begin
        for k := 300 downto 1 do
            begin
                d:=k+sh;
                if ((d>0)and(d<300)) then
                  begin
                     SFTabla[Sa,d]:=SFTabla[Sa,k];
                     SFTabla[Sa,k]:=0;
                  end;
            end;
      end;

  FTForm.lblVal2.caption:=' Shift OK ';
  if FTForm.cbNaplo.checked then
       begin
        FTForm.Memo1.Lines.Append('    SET SNr:'+inttostr(Sa)+' shift:'+inttostr(sh) +FTForm.lblVal.caption);
      end;
end;
function myShiftS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myShiftF(Calc);         //SSen
end;
function myShiftP(var Calc : TFormulaCalc):TCalcItem;
begin
  Calc.ItemN[1]:=50+Calc.ItemN[1];         //PSen
  Result:=myShiftF(Calc);
end;
function myShiftV(var Calc : TFormulaCalc):TCalcItem;
begin
  Calc.ItemN[1]:=100+Calc.ItemN[1];        //VSen
  Result:=myShiftF(Calc);
end;



//moving avg filter Sensor
//MAVGFilterV(1,100,10);  V1=avg(hossz, ablak,ismétlés)
function myAtlagFilterF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,Last:integer;
  w,rep:integer;             //Median window
  j,k:integer;      //  offs,
  temp:double;
begin
  Sa:=  Trunc(Calc.ItemN[3])+S0;  //Source, Dest Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E7: SPF index error (0~200): Rep:'+Calc.ItemS[3]+', window:'+Calc.ItemS[2]+', mintaszám:'+Calc.ItemS[1]+', szenzor'+Calc.ItemS[0]);
  Last:=mx+Trunc(Calc.ItemN[2]);
  w:=   Trunc(Calc.ItemN[1]);
  Rep:= Trunc(Calc.ItemN[0]);

  while Rep>0 do
    begin
      for k := 1 to Last-w do
        begin
          temp:=0;
          for j:=k to k+w-1 do  temp:=temp+SFTabla[Sa,j];    //aktuális
          SFTabla[Sa,k]:=temp/w; // (w div 2)
        end;
      dec(Rep);
  end;


// setN(result,temp);
 FTForm.lblVal2.caption:=' Moving avg Ok: '+Calc.ItemS[2]+','+Calc.ItemS[1]+','+Calc.ItemS[0];

end;
function myAtlagFilterS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myAtlagFilterF(Calc,0);
end;
function myAtlagFilterP(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myAtlagFilterF(Calc,50);
end;
function myAtlagFilterV(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myAtlagFilterF(Calc,100);
end;

//Median filter Sensor
//MedianFilterV(1,100,10);  V1=Median(hossz, ablak)
function myMedianFilterF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,Last:integer;
  w:integer;             //Median window
  i,j,k,Half:integer;
  temp:double;
  mcnt:integer;          //aktuálisnál nagyobb elemek száma
  ecnt:integer;          //a ktuálissal egyenlõ elemek száma
begin
  Sa:=  Trunc(Calc.ItemN[2])+S0;  //Source, Dest Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E7: SPF index error (0~200):'+Calc.ItemS[2]+','+Calc.ItemS[1]+','+Calc.ItemS[0]);
  Last:=mx+Trunc(Calc.ItemN[1]);
  w:=   Trunc(Calc.ItemN[0]);

  Half:= w div 2;

  for k := 1 to Last-w do
      begin
        for j:=k to k+w-1 do
            begin
              mcnt:=0;                //aktuálisnál nagyobb elemek száma
              ecnt:=0;                //aktuálissal egyenlõ elemek száma
              temp:=SFTabla[Sa,j];    //aktuális

              for i:= k to k+w-1 do
                  if SFTabla[Sa,i]>temp then  inc(mcnt)                             //nagyobb
                                        else if SFTabla[Sa,i]=temp then inc(ecnt);  //egyenlõ

              if (mcnt<=Half) and (mcnt+ecnt>=Half) then  break;                    //ha nagyobb elem kevesebb= mint a fél ablak és nagyobb + egyenlõ elemszám >= mint fél ablak akkor ez a szám a medián
            end;

        SFTabla[Sa,k]:=SFTabla[Sa,j];
    end;



 //temp:=wind[tem];
 setN(result,temp);

 FTForm.lblVal2.caption:=' Median filter Ok: '+Calc.ItemS[2]+','+Calc.ItemS[1]+','+Calc.ItemS[0];

end;
function myMedianFilterS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myMedianFilterF(Calc,0);
end;
function myMedianFilterP(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myMedianFilterF(Calc,50);
end;
function myMedianFilterV(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myMedianFilterF(Calc,100);
end;

//LP filter
function MyLPFilterF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,Last,order:integer;
  j:integer;
  a,sum,avg:double;
begin
  Sa:=  Trunc(Calc.ItemN[3])+S0;  //Source, Dest Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E8: Sensor index error (0~200):'+Calc.ItemS[3]);
  Last:=mx + Trunc(Calc.ItemN[2]);
  a:=Calc.ItemN[1];
  order:= Trunc(Calc.ItemN[0]);

//21.02.26. ?? kezdõérték
  avg:=0;
  for j := 1 to Last do  avg:=avg+ SFTabla[Sa,j];
  avg:=avg/Last;
///


  for Order := 1 to Order do
  begin
    sum:=avg; //kezdo érték!!??
    for j := 1 to Last- 1 do
       begin
          sum := a*Sum +(1-a)* SFTabla[Sa,j+1];
          SFTabla[Sa,j]:=sum;
       end;
  end;
end;


function MyLPFilterS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=MyLPFilterF(Calc,0);
end;
function MyLPFilterP(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=MyLPFilterF(Calc,50);
end;
function MyLPFilterV(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=MyLPFilterF(Calc,100);
end;


//2021.09.26.
//Cont filter        F(Sen,Last+,Wind,Treshold/Max-TH/)

function MyContFilterF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,Last,Wind,a,b,p,p1,p2:integer;
  j,max1,max2:integer;
  sum,avg,min,max,m,c,TH,SVal:double;
  GAP:boolean;
  St:integer;
begin
  Sa:=  Trunc(Calc.ItemN[3])+S0;  //Source, Dest Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E8: Sensor index error (0~200):'+Calc.ItemS[3]);

  Last:=mx + Trunc(Calc.ItemN[2]);

  Wind:= Trunc(Calc.ItemN[1]);              //Half windows
  if Wind<1 then  raise Exception.Create('E9: Window error. ( W >=1):'+Calc.ItemS[1]);

  TH:= Calc.ItemN[0];         //Treshold pl.: - 0.05 horony

  //  ShowMessage('TH:'+formatFloat('0.000',TH));                                //              + 0.05 pupli

  GAP:= (TH<0);                      //
  TH:= Abs(TH);


 //21.02.26. ?? kezdõérték
  min:= SFTabla[Sa,1];
  max:=min;


   for j := 2 to Last do       //j1 hiba
     begin
        if SFTabla[Sa,j]<min then begin p1:=j;min:= SFTabla[Sa,j];  end;
        if SFTabla[Sa,j]>max then begin p2:=j;max:= SFTabla[Sa,j];  end;
     end;


     if GAP then TH:=max-TH     //küszöb
            else TH:=min+TH;

     p:=2;

     while (p <= Last) do
            begin
                if GAP then while (p<=Last) and (SFTabla[Sa,p]<TH) do inc(p)   // HL
                       else while (p<=Last) and (SFTabla[Sa,p]>TH) do inc(p);   // HL

                p1:=p-Wind;
                if p1<2 then  p1:=2;
                if (p>=Last)    then     // horonyban végzõdik
                     begin
                        p2:=Last;
                        m:= 0;c:=SFTabla[Sa,p1];
                        for j := p1 to p2 do SFTabla[Sa,j]:= c;  //horony feltöltés lineáris adattal
                        break;  //itt a vége
                     end;

                if p1<3 then             //horonyban kezdõdik
                     begin
                        p1:=1;
                        p2:=p+Wind;
                        if p2>Last then   break;

                        m:= 0;c:=SFTabla[Sa,p2];
                        for j := p1 to p2 do SFTabla[Sa,j]:= c;  //horony feltöltés lineáris adattal
                     end;




                if GAP then while (p<=Last) and (SFTabla[Sa,p]>TH) do inc(p)   // LH
                       else while (p<=Last) and (SFTabla[Sa,p]<TH) do inc(p);  // LH

                p2:=p+Wind;
                if (p2>Last) then p2:=Last;
                if (p2>=Last)    then     //végzõdik
                     begin
                        p2:=Last;
                        m:= 0;c:=SFTabla[Sa,p1];
                        for j := p1 to p2 do SFTabla[Sa,j]:= c;  //horony feltöltés lineáris adattal
                        break;  //itt a vége
                     end;

                 m:= (SFTabla[Sa,p2]-SFTabla[Sa,p1])/(p2-p1+1);
                 c:=SFTabla[Sa,p1];
                 for j := p1 to p2 do SFTabla[Sa,j]:= c +m*(j-p1);  //horony feltöltés lineáris adattal

                 p:=j+1;
            end;
 //     end;


////  if  GAP then         //TH<0  pupli
//   //   begin
//        if GAP then    TH:=min+TH       //küszöb
//               else    TH:=max-TH;
//        p:=2;
//
//       while (p <= Last) do
//            begin
//              if GAP then while (p<=Last) and (SFTabla[Sa,p]>TH) do inc(p)   // HL
//                     else while (p<=Last) and (SFTabla[Sa,p]<TH) do inc(p);
//
//                p1:=p-Wind;
//                if p1<2 then  p1:=2;
//                if (p>=Last)    then     // horonyban végzõdik
//                     begin
//                        p2:=Last;
//                        m:= 0;c:=SFTabla[Sa,p1];
//                        for j := p1 to p2 do SFTabla[Sa,j]:= c;  //horony feltöltés lineáris adattal
//                        break;  //itt a vége
//                     end;
//
//                if p1<3 then             //horonyban kezdõdik
//                     begin
//                        p1:=1;
//                        p2:=p+Wind;
//                        if p2>Last then   break;
//
//                        m:= 0;c:=SFTabla[Sa,p2];
//                        for j := p1 to p2 do SFTabla[Sa,j]:= c;  //horony feltöltés lineáris adattal
//                     end;
//
//
//
//
//              if GAP then while (p<=Last) and (SFTabla[Sa,p]<TH) do inc(p)   // LH
//                     else while (p<=Last) and (SFTabla[Sa,p]>TH) do inc(p);  // LH
//                p2:=p+Wind;
//                if (p2>Last) then p2:=Last;
//                if (p2>=Last)    then     //végzõdik
//                     begin
//                        p2:=Last;
//                        m:= 0;c:=SFTabla[Sa,p1];
//                        for j := p1 to p2 do SFTabla[Sa,j]:= c;  //horony feltöltés lineáris adattal
//                        break;  //itt a vége
//                     end;
//
//                 m:= (SFTabla[Sa,p2]-SFTabla[Sa,p1])/(p2-p1+1);
//                 c:=SFTabla[Sa,p1];
//                 for j := p1 to p2 do SFTabla[Sa,j]:= c +m*(j-p1);  //horony feltöltés lineáris adattal
//
//                 p:=j+1;
//            end;
//       end;

end;





function MyContFilterS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=MyContFilterF(Calc,0);
end;
function MyContFilterP(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=MyContFilterF(Calc,50);
end;
function MyContFilterV(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=MyContFilterF(Calc,100);
end;








//
function MyButterFilterF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,Last:integer;
  j:integer;
begin
  Sa:=  Trunc(Calc.ItemN[2])+S0;  //Source, Dest Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E7: SPF index error (0~200): Rep:'+Calc.ItemS[3]+', window:'+Calc.ItemS[2]+', mintaszám:'+Calc.ItemS[1]+', szenzor'+Calc.ItemS[0]);
  Last:=mx+Trunc(Calc.ItemN[1]);

  for j := 2 to Last do
     begin
       // Butterworth filter with cutoff frequency 0.01*sample frequency (FS=5Hz)
        Wind[j] :=   (SFTabla[Sa,j] + 2*SFTabla[Sa,j-1] + SFTabla[Sa,j-2])/4.841
                  +(1.78* Wind[j-1]  -0.948 * Wind[j-2])/4.841;
     end;


  for j := 1 to Last do
     begin
        // Butterworth filter with cutoff frequency 0.01*sample frequency (FS=5Hz)
        SFTabla[Sa,j] :=Wind[j+1];
     end;

end;
function myButterFilterS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myButterFilterF(Calc,0);
end;
function myButterFilterP(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myButterFilterF(Calc,50);
end;
function myButterFilterV(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myButterFilterF(Calc,100);
end;

//minF(fn,tol,ig)
function myminF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,idx:integer;
  min:double;
begin
  Sa:= Trunc(Calc.ItemN[2])+S0;  //FN Szenzor nr
  idx:=Trunc(Calc.ItemN[1]);

 if (Sa>200)or (Sa<0) then  raise Exception.Create('E4: SPF index error (0~200):'+Calc.ItemS[2]+Calc.ItemS[1]+','+Calc.ItemS[0]);



  min:=SFTabla[Sa,Idx];
  for idx:=idx to mx + Trunc(Calc.ItemN[0]) do
      if SFTabla[Sa,Idx] < min then min:=SFTabla[Sa,Idx];

 setN(result,min);
 //Tablaba('Min',min);
 FTForm.lblVal.caption:='Min: ';
end;
function myminS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myminF(Calc,0);
end;
function myminP(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myminF(Calc,50);
end;
function myminV(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myminF(Calc,100);
end;

//maxF(fn,tol,ig)
function mymaxF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  idx,Sa:integer;
  max:double;
begin
  Sa:= Trunc(Calc.ItemN[2])+S0;  //FN Szenzor nr

  if (Sa>200)or (Sa<0) then  raise Exception.Create('E2: SPF index error (0~200):'+Calc.ItemS[2]+Calc.ItemS[1]+','+Calc.ItemS[0]);

  idx:=Trunc(Calc.ItemN[1]);
  max:=SFTabla[Sa,Idx];
  for idx:=idx to mx + Trunc(Calc.ItemN[0]) do
      if SFTabla[Sa,Idx] > max then max:=SFTabla[Sa,Idx];

 setN(result,max);
 FTForm.lblVal.caption:='Max: ';

end;
function mymaxS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=mymaxF(Calc,0);
end;
function mymaxP(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=mymaxF(Calc,50);
end;
function mymaxV(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=mymaxF(Calc,100);
end;

//max-min(fn,tol,ig)
function mydeltaF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,idx,Last:integer;
  max,min,Delta:double;
begin
  Sa:=  Trunc(Calc.ItemN[2])+S0;  //FN Szenzor nr
   if (Sa>200)or (Sa<0) then  raise Exception.Create('E1: SPF index error (0~200):'+Calc.ItemS[2]+Calc.ItemS[1]+','+Calc.ItemS[0]);
  idx:= Trunc(Calc.ItemN[1]);
  Last:=mx + Trunc(Calc.ItemN[0]);
  max:=SFTabla[Sa,Idx];
  min:=max;
  for idx:=idx to Last do
      if SFTabla[Sa,Idx] > max then max:=SFTabla[Sa,Idx]
       else if SFTabla[Sa,Idx] < min then min:=SFTabla[Sa,Idx];

 Delta:=max-min ;
 setN(result,Delta);

 FTForm.lblVal.caption:='Delta: ';

end;
function mydeltaS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=mydeltaF(Calc,0);
end;
function mydeltaP(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=mydeltaF(Calc,50);
end;
function mydeltaV(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=mydeltaF(Calc,100);
end;

//AVG(fn,tol,ig)
function myAVGF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,idx,Last,n:integer;
  avg:double;
begin
  Sa:=  Trunc(Calc.ItemN[2])+S0;  //FN Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E5: SPF index error (0~200):'+Calc.ItemS[2]+Calc.ItemS[1]+','+Calc.ItemS[0]);

  idx:= Trunc(Calc.ItemN[1]);
  Last:=mx + Trunc(Calc.ItemN[0]);
  avg:=0;
  n:=0;
  for idx:=idx to Last do
    begin
       avg:=avg+ SFTabla[Sa,Idx];
       inc(n);
    end;
  if n>0 then avg:=avg/n;
 setN(result,avg);

 FTForm.lblVal.caption:='Átlag: ';

end;

function myAVGS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myAVGF(Calc,0);
end;

function myAVGP(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myAVGF(Calc,50);
end;
function myAVGV(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myAVGF(Calc,100);
end;

//Median
function myMedianF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,idx,Last,Half:integer;
  i,j:integer;     // ,k
  temp:double;
  mcnt:integer;          //aktuálisnál nagyobb elemek száma
  ecnt:integer;          //a ktuálissal egyenlõ elemek száma
begin
  Sa:= Trunc(Calc.ItemN[2])+S0;  //FN Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E6: SPF index error (0~200):'+Calc.ItemS[2]+Calc.ItemS[1]+','+Calc.ItemS[0]);

  idx:=Trunc(Calc.ItemN[1]);
  Last:=mx + Trunc(Calc.ItemN[0]);
  Half:=(Last-idx) div 2;

 //   Pick up window elements
  for i:=idx to Last do  wind[i]:=SFTabla[Sa,i];


  for j:=idx to Last do
   begin
      mcnt:=0;          //aktuálisnál nagyobb elemek száma
      ecnt:=0;          //aktuálissal egyenlõ elemek száma
      temp:=wind[j];    //aktuális

      for i:= idx to Last do
             if wind[i]>temp then  inc(mcnt)                       //nagyobb
                             else if wind[i]=temp then inc(ecnt);  //egyenlõ

     if (mcnt<=Half) and (mcnt+ecnt>=Half) then  break;            //ha nagyobb elem kevesebb= mint a fél ablak és nagyobb + egyenlõ elemszám >= mint fél ablak akkor ez a szám a medián
   end;

 setN(result,temp);

 FTForm.lblVal.caption:='Median: ';

end;
function myMedianS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myMedianF(Calc,0);
end;
function myMedianP(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myMedianF(Calc,50);
end;
function myMedianV(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myMedianF(Calc,100);
end;

function mySetCell(var Calc : TFormulaCalc):TCalcItem;
var
  CR,s:string; //   ,ss
  Dec:integer;
 begin


  if FTForm.Dec4.checked then    Dec:=4 else Dec:=3;

  CR:=uppercase(Calc.ItemS[1]);
  s:=  Calc.ItemS[0];
  if Calc.Item[0].typ =fdtnumber then
   begin
      s:= FloatToStrF(strToFloatP(midstr(Calc.ItemS[0],2,length(Calc.ItemS[0])-1)), ffFixed, 8, Dec);
   end;

   FTForm.formulas[ord(CR[1])-$40,strtoint(midstr(CR,2,10))]:=s;
   FTForm.sheet.Cells[ord(CR[1])-$40,strtoint(midstr(CR,2,10))]:=s;


end;

function myGetCell(var Calc : TFormulaCalc):TCalcItem;
var
  CR:string;
begin
 CR:=uppercase(Calc.ItemS[0]);
 setS(result,FTForm.sheet.Cells[ord(CR[1])-$40,strtoint(midstr(CR,2,10))]);
end;


procedure myInitFn(var AF:TArtFormula);
begin
with AF as  TArtFormula do
  begin
    AddUserFunction('SensorS', 3,myCopyS, nil,false,true);
    AddUserFunction('SensorP', 3,myCopyP, nil,false,true);
    AddUserFunction('SensorV', 3,myCopyV, nil,false,true);

    AddUserFunction('SHIFT',   2,myShiftF, nil,false,true);
    AddUserFunction('SHIFTS',  2,myShiftS, nil,false,true);
    AddUserFunction('SHIFTP',  2,myShiftP, nil,false,true);
    AddUserFunction('SHIFTV',  2,myShiftV, nil,false,true);





    AddUserFunction('SCOPY',   3,myCopyF, nil,false,true);
    AddUserFunction('SCOPYS',  3,myCopyS, nil,false,true);
    AddUserFunction('SCOPYP',  3,myCopyP, nil,false,true);
    AddUserFunction('SCOPYV',  3,myCopyV, nil,false,true);




    AddUserFunction('minS', 3,myminS, nil,false,true);      //F100, 2, D[x]= F100[x]
    AddUserFunction('minP', 3,myminP, nil,false,true);      //F100, 2, D[x]= F100[x]
    AddUserFunction('minV', 3,myminV, nil,false,true);      //F100, 2, D[x]= F100[x]

    AddUserFunction('maxS', 3,mymaxS, nil,false,true);      //min fv call back, pl. ütés számítás
    AddUserFunction('maxP', 3,mymaxP, nil,false,true);      //min fv call back, pl. ütés számítás
    AddUserFunction('maxV', 3,mymaxV, nil,false,true);      //min fv call back, pl. ütés számítás

    AddUserFunction('deltaS', 3,mydeltaS, nil,false,true);  //max-min
    AddUserFunction('deltaP', 3,mydeltaP, nil,false,true);  //max-min
    AddUserFunction('deltaV', 3,mydeltaV, nil,false,true);  //max-min

    AddUserFunction('atlagS', 3,myavgS, nil,false,true);    //átlag
    AddUserFunction('atlagP', 3,myavgP, nil,false,true);    //átlag
    AddUserFunction('atlagV', 3,myavgV, nil,false,true);    //átlag

    AddUserFunction('MedianS', 3,myMedianS, nil,false,true);    //átlag
    AddUserFunction('MedianP', 3,myMedianP, nil,false,true);    //átlag
    AddUserFunction('MedianV', 3,myMedianV, nil,false,true);    //átlag

    AddUserFunction('AtlagFilterS', 4,myAtlagFilterS, nil,false,true);
    AddUserFunction('AtlagFilterP', 4,myAtlagFilterP, nil,false,true);
    AddUserFunction('AtlagFilterV', 4,myAtlagFilterV, nil,false,true);

    AddUserFunction('MMedianFilterS', 3,myMedianFilterS, nil,false,true);
    AddUserFunction('MMedianFilterP', 3,myMedianFilterP, nil,false,true);
    AddUserFunction('MMedianFilterV', 3,myMedianFilterV, nil,false,true);

    AddUserFunction('LPFilterS', 4,myLPFilterS, nil,false,true);
    AddUserFunction('LPFilterP', 4,myLPFilterP, nil,false,true);
    AddUserFunction('LPFilterV', 4,myLPFilterV, nil,false,true);

    //2021.09.26.
    AddUserFunction('ContFilterS', 4,myContFilterS, nil,false,true);
    AddUserFunction('ContFilterP', 4,myContFilterP, nil,false,true);
    AddUserFunction('ContFilterV', 4,myContFilterV, nil,false,true);
   ////







    AddUserFunction('ButterFilterS', 3,myButterFilterS, nil,false,true);
    AddUserFunction('ButterFilterP', 3,myButterFilterP, nil,false,true);
    AddUserFunction('ButterFilterV', 3,myButterFilterV, nil,false,true);

    AddUserFunction('SetExcel', 2,mySetCell, nil,false,true);
    AddUserFunction('GetExcel', 1,myGetCell, nil,false,true);

  end;

end;


procedure TFTForm.InitFormula(Sender: TObject);
var
i,j:integer;
begin
    SPRandom(nil);
    myInitFn(ArtP2);
    myInitFn(Excel);

    for i:=1 to 26 do Sheet.Cells[i,0] := chr(ord('A')+i-1);
    for i:=1 to Sheet.RowCount do Sheet.Cells[0,i] := inttostr(i);
    for i:=1 to 26 do for j:=1 to Sheet.RowCount do formulas[i,j] := '';

    Sheet.Cells[1,0] :='A/komment';
    Sheet.Cells[2,0] :='B/komment';
    Sheet.Cells[3,0] :='C/méret Fv';
    Sheet.Cells[4,0] :='D/névleges';
    Sheet.Cells[5,0] :='E/etalon+korr';
    Sheet.Cells[6,0] :='F/kalib 0';
    Sheet.Cells[7,0] :='G/Kalib 1.';
    Sheet.Cells[8,0] :='H/Mért érték';

    Sheet.Cells[9,0] :='I/külsõ méret';
    Sheet.Cells[10,0]:='J/külsõ érték';

    formulas[9,1] :='Ra';
    formulas[9,2] :='Rz';
    formulas[9,3] :='RMax';


    formulas[9,5] :='Alfa[ppm/C°]';
    formulas[9,6] :='Temp[C°]:';
    formulas[10,5] :='0.0';
    formulas[10,6] :='20.0';






    Sheet.ColWidths[1] := 150;
    Sheet.ColWidths[2] := 150;

    Sheet.ColWidths[7] := 90;

end;
procedure TFTForm.MeresTest(Sender: TObject);
begin
   if sender=btnRandomSP then  SPRandom(nil);
   P_fillClick(btnPRG); //virtuális szezorok frissítése
   P_Eval(nil);
   formMain.copyVals(nil);
end;

procedure TFTForm.PreProc;
var
prg:string;
begin
  prg:=edtPRG.Text;
  myProcs(prg);
end;



//bõvítve  Get avg  Sx, Px, Fx
procedure TFTForm.P_fillClick(Sender: TObject);
var
  s,ss:string;
  ST:char;
  p:Double;
  c:integer;
  Sen,Spoz:integer;
  Rdp:integer;
  t1, t2 : TTime;

  Sa:integer;

begin
  Memo1.Lines.Clear;
  VarCnt:=0;
  label30.Caption:='?';
  Memo2.Lines.Clear;
  label32.Caption:='?';

  ERow:=1;// excel tábla
  ECol:=5;

  s:='';
  t1:=Time;
  if         sender=btnFN1 then s:=edtFN1.Text              //lekérdezés
     else if sender=btnFeldolg then s:=edtFeldolgoz.Text
     else if sender=btnFN2 then s:=edtFN2.Text
     else if sender=btnPRG then s:=edtPRG.Text
     else if sender=btnMem2 then s:=Memo2.Lines.Text
     ;


   Memo2.Lines.Clear;
   Memo2.Lines.Add(s);

  if (leftstr(s,2)='--')or (length(s)<1) then exit;

  ss:=myProcs(s);
  if (sender=btnFN1) or (sender=btnFN2) then
      begin
        ss:=FloatToStrF(strToFloatP(ss), ffFixed, 8, 6);
        lblVal.Caption:=lblVal.Caption+FloatToStrF(strToFloatP(ss), ffFixed, 8, 6);
      end;


  lblTime.Caption:='time: '+formatdatetime('ss:zzz',time-t1);

 end;

procedure TFTForm.P_GetVal(Vname: string; n: Integer; var DResult:double; var Val: string; wantnumber: Boolean);
var
Sa:integer;
begin
  DResult:=0;
  Sa:= strtoint(Copy(Vname,2, 10));     //   edtFF.text[2]

  case Vname[1] of
   'S':begin
          Dresult:=SFTabla[Sa,SourceIdx] ;     //lvdt szenzor
       end;
   'P':begin
          Dresult:=SFTabla[Sa+50,SourceIdx];   //airgage szenzor
       end;
   'V':begin
          Dresult:=SFTabla[Sa+100,SourceIdx];  //Function
       end;
  end;

  if FTForm.cbNaplo.checked then
        FTForm.Memo1.Lines.Append('1:GetVal'+'Vn:'+Vname+'  SNr:'+inttostr(Sa)+ ' idx:'+inttostr(SourceIdx)+' val:'+floattostr(DResult));

end;

procedure TFTForm.P_GetVarCount(Vname: string; var count: Integer; wantnumber: Boolean);

begin
 with FTForm do
 begin
    count:=3;
    if cbNaplo.checked then
      begin
        Memo1.Lines.Append('2:GetCount:');
        Memo1.Lines.Append('3:Vn:'+Vname+' n:'+inttostr(count));
      end;
 end;
    wantnumber:=true;
end;

procedure TFTForm.btnChartClick(Sender: TObject);
var
c,b,dy :integer;
d:real;
Sa:integer;
begin

    if cbClearGraf.checked then  RChart1.ClearGraf;

    RChart1.Scale1Y.RangeHigh:=strtoint(edtY0.text)+strtoint(edtDY.text);
    RChart1.Scale1Y.RangeLow:=strtoint(edtY0.text)-strtoint(edtDY.text);;
    RChart1.Scale1Y.RangeLow:=strtoint(edtY0.text)-strtoint(edtDY.text);;

    RChart1.GridDy:=strtoint(edtY0.text) div 20;

    Sa:=strtoint(edtSa.text);
    case SelSPV.ItemIndex of
      1:Sa:=Sa+50;  //P szenzor
      2:Sa:=Sa+100; //V szenzor
    end;


    RChart1.MoveTo(1,0);
    case SelSPV.ItemIndex of
        0: RChart1.DataColor:=clred;
        1: RChart1.DataColor:=clBlue;
        2:RChart1.DataColor:=clGreen;
    end;

    for c:=1 to mx do
      begin
        d:=(SFTabla[Sa,c]*1000);
        if c=1 then RChart1.MoveTo(c,d)
               else RChart1.DrawTo(c,d);
      end;

    RChart1.ShowGraf;

    RChart1.DataColor:=clblack;

end;

procedure TFTForm.P_clearSheet(Sender: TObject);
var
col,row:integer;
begin
  if Application.MessageBox(
    PChar('Biztosan törölhetõ a tábala?'),
    PChar('Tábla törlés megerõsítése'),
    MB_YESNO or MB_DEFBUTTON2 or MB_ICONQUESTION) = IDYES then
      begin
        for col:=1 to 26 do
          for row:=1 to RowCnt do     //   64
            begin
              Formulas[Col,Row]:='';
              end;
        ftext.Text:='';
        Eval;
     end;
end;

procedure TFTForm.P_DeleteLine(Sender: TObject);
var
r,c,d:integer;
begin
 d:=strtoint(lblLine.Caption);

  if Application.MessageBox(
    PChar('Biztosan törölhetõ a '+inttostr(d)+' sor?'),
    PChar('Törlés megerõsítése'),
    MB_YESNO or MB_DEFBUTTON2 or MB_ICONQUESTION) = IDYES then
      begin

        for r := d to RowCnt - 1 do
            for c:=1 to 26 do  formulas[c,r]:= formulas[c,r+1];
        Eval;
      end;

end;



procedure TFTForm.btnInsertRowClick(Sender: TObject);
var
r,c,d:integer;
begin
 d:=strtoint(lblLine.Caption);

  if Application.MessageBox(
    PChar('Biztosan beszúrod a '+inttostr(d)+'. sort?'),
    PChar('Beszúrás megerõsítése'),
    MB_YESNO or MB_DEFBUTTON2 or MB_ICONQUESTION) = IDYES then
      begin

//        for r := d to RowCnt - 1 do
        for r := RowCnt - 1 downto d do
            for c:=1 to 26 do
              begin
                formulas[c,r+1]:= formulas[c,r];
                formulas[c,r]:='';;
              end;
        Eval;
      end;
end;




procedure TFTForm.CopyToArchive(SourceFile,SubDir:string);
var
FileArch:string;
begin
   SubDir:=SubDir+'\';
   if not(directoryexists(Path+Subdir)) then
      if not(createdir(Path+SubDir)) then
      ShowMessage('Path create error:'+SubDir);   //#     'Nem sikerült könytárat létrehozni!!  '


  if fileexists(SourceFile) then
    begin
        FileArch:=FormatDateTime('yymmdd_hhmmss_',now); //#   file név dt    'yymmdd_hhmmss';
        FileArch:=Subdir+FileArch+Sourcefile;
        CopyFile(PWideChar(SourceFile),PWideChar( FileArch),true);
     end;

end;







procedure TFTForm.P_eval(Sender: TObject);
begin
  Eval;
  SheetClick(Self);
end;

procedure TFTForm.P_LoadSheetClick(Sender: TObject);
var
  F: TextFile;
  FileName:string;
  col, row: Integer;
  TmpStr: string;
begin

  Sheet.ColWidths[9]:=100;

//Load formula
  FileName:=path + Rajzszam+'_Formula.txt';
  lblFile.Caption:='Load:'+ FileName;

  AssignFile(F, FileName);
  Reset(F);
  Readln(F, TmpStr);
  if TmpStr='FSH' then
    begin
       Readln(F,col,row);

      for col:=1 to 26 do
       begin
          //if col<>6 then for row:=1 to RowCnt  do
          Formulas[Col,Row]:='';   //  64 //24.07.11.???
       end;
      while not Eof(F)do
        try
            Readln(F,Col,Row,TmpStr);
             if TmpStr[1]=' ' then TmpStr:=Copy(TmpStr,2,1000);
            Formulas[Col,Row]:=TmpStr;
        except;end;
    end;

  CloseFile(F);

  for row:=1 to frmMain.etabla.RowCount - 1 do          //21.01.24. kalibrálási adatok áttoltése E tablából. Ott van mentve.
     begin
        formulas[4,row]:= frmMain.etabla.cells[1 ,row];      //névleges meret
        formulas[5,row]:= frmMain.etabla.cells[6 ,row];      //etalon
        if  formulas[5,row]<>'' then                         //ha van etalon érték
            begin
              TmpStr:=  frmMain.etabla.cells[11,row];     // ha van calibrált érték
              if Length(TmpStr)>0 then formulas[6,row]:= TmpStr;//frmMain.etabla.cells[11,row];
               formulas[7,row]:= frmMain.etabla.cells[12,row];
            end;
     end;
  Eval;
  lblFile.Caption:=lblFile.Caption+' Ok';

end;

procedure TFTForm.P_SaveSheetClick(Sender: TObject);
var
  F: TextFile;
  Col, Row: Integer;
  FileName,s:string;

begin
  FileName:=path + Rajzszam+'_Formula.txt';
  AssignFile(F, FileName);
  Rewrite(F);
  Writeln(F,'FSH');
  Writeln(F,26,' ',RowCnt);       //  64

   for Col:=1 to 26 do
   for Row:=1 to RowCnt do           //64
          try
//            if (formulas[Col,Row][1] <> '')then Writeln(F,Col,' ',Row,' ',formulas[Col,Row]);     //TAB
           if (length(formulas[Col,Row])>0)then Writeln(F,Col,' ',Row,' ',formulas[Col,Row]);     //TAB    Trim

          except;  end;

   CloseFile(F);



   CopyToArchive(FileName,'C_Archiv');



  {
  //21.09.28
  FileName:=Rajzszam+'_Formula.csv';
  AssignFile(F, FileName);
  Rewrite(F);
  //Writeln(F,'FSH2');
  //Writeln(F,26,' ',RowCnt);       //  64

   for Row:=1 to RowCnt do           //64
    begin
        s:='';
        for Col:=1 to 26 do
             try
              // if RightBStr(formulas[Col,Row],1)= '=' then s:=s+'=';
             finally
               s:=s+formulas[Col,Row]+';'
             end;

        Writeln(F,s);
    end;

   CloseFile(F);
   }

end;

procedure TFTForm.FormCreate(Sender: TObject);
begin



     {$ifdef LPD_PSAShaft1F}
          FTForm.Panel3.visible:=true;
//      {$ELSE}
//          FTForm.Panel3.visible:=false;
      {$endif }

  btnBetoltesClick(sender); //Mérés feldolgozó Prg betöltés
  InitFormula(sender);      // formula és Excel sheet inicializálás
  P_LoadSheetClick(sender); // excel tábla betöltés
end;

procedure TFTForm.btnClearLogClick(Sender: TObject);
begin
Memo1.Lines.Clear;
end;





procedure TFTForm.btnMentesClick(Sender: TObject);
var
MI: TMemoryStream;
SubDir,FileArch:string;
begin

// if fileexists('C_Archiv\*_PRG.txt') then
// if not ('' = FileSearch(fileName,'C_Archiv\*_PRG.txt'))  then
//  if fileexists('*_PRG.txt')  then
    begin
       SubDir:='C_Archiv';
       if not(directoryexists(Path+Subdir)) then
            if not(createdir(Path+SubDir)) then
                      ShowMessage('Path create error:'+SubDir);   //#     'Nem sikerült könytárat létrehozni!!  '
        FileArch:=FormatDateTime('yymmdd_hhmmss_',now); //#   file név dt    'yymmdd_hhmmss';


        edtPrg.Lines.SaveToFile(Path+SubDir+'\'+Filearch+Rajzszam+'_PRG.txt');
    end;

  try
    MI:=TMemoryStream.Create;
    edtPrg.Lines.SaveToStream(MI);
    EncryptNSave(Rajzszam+'_PRG.cry',MI);
  finally
    MI.Free;
  end;


end;







procedure TFTForm.btnBetoltesClick(Sender: TObject);
var
MO: TMemoryStream;
begin
  if fileexists(Rajzszam+'_PRG.txt') then
    begin
      edtPrg.Lines.LoadFromFile(Rajzszam+'_PRG.txt');
      exit;
    end;


  if fileexists(Rajzszam+'_PRG.cry') then // edtPrg.Lines.LoadFromFile('PRG.cry');
  try
    MO := TMemoryStream.Create;
    LoadNDecrypt(Rajzszam+'_PRG.cry',MO);
    edtPrg.Lines.LoadFromStream(MO);
  finally
    MO.Free;
  end;


end;

procedure TFTForm.btnSinusClick(Sender: TObject);
var
Sen,Spoz:integer;
Val:double;
begin
    Sen:=strtoint(edtSinus.Text);
      for Spoz:=1 to 300 do
        SFTabla[Sen,Spoz]:=SFTabla[Sen,Spoz]+0.5*sin(2*pi*spoz/100)/10;

    mx:=300;

end;

procedure TFTForm.btnGAPClick(Sender: TObject);
var
Sen,Spoz:integer;
Val:real;
begin

    if cbBorda.Checked then  Val:=0.2
                       else  Val:=-0.2;

    Sen:=strtoint(edtSinus.Text);
    for Spoz:=1 to 10   do  SFTabla[Sen,Spoz]:=Val;
    for Spoz:=30 to 40  do  SFTabla[Sen,Spoz]:=Val;
    for Spoz:=90 to 110 do  SFTabla[Sen,Spoz]:=Val;


end;


procedure TFTForm.btnP100umClick(Sender: TObject);
var
Sen,SPoz:integer;
Val:real;
begin
    if cbBorda.Checked then  Val:= 0.1
                       else  Val:=-0.1;
     Sen:=strtoint(edtSinus.Text);
    for Spoz:=1 to 300 do  SFTabla[Sen,Spoz]:=SFTabla[Sen,Spoz]+Val;
    mx:=300;
end;



procedure TFTForm.btnGetNamesClick(Sender: TObject);
var
row:integer;
begin
for row:=1 to frmMain.etabla.rowcount-1 do
                 formulas[2,row]:= frmMain.etabla.cells[0 ,row];


  Eval;
  lblFile.Caption:=lblFile.Caption+' Ok';

end;

procedure TFTForm.SPNull(Sender: TObject);
var
Sen,Spoz:integer;
Val:double;
begin
    for Sen:=1 to 200 do
      for Spoz:=1 to 500 do
         begin
          SFTabla[Sen,Spoz]:= 0;  //+/- 0mm
        end;

end;

procedure TFTForm.SPRandom(Sender: TObject);
var
Sen,Spoz:integer;
Val:double;
begin
    for Sen:=1 to 50 do
      for Spoz:=1 to 300 do
        begin
          SFTabla[Sen,Spoz]:=    (random-0.5)/25;  //+/- 0.02mm
          SFTabla[Sen+50,Spoz]:= (random-0.5)/25;  //+/- 0.02mm
        end;
end;

procedure TFTForm.Button6Click(Sender: TObject);
begin
 RChart1.ClearGraf;
end;

procedure TFTForm.cbClearGrafClick(Sender: TObject);
begin
if cbClearGraf.checked then  RChart1.ClearGraf;
end;





procedure TFTForm.cbLegfelulClick(Sender: TObject);
begin
if cbLegFelul.Checked then FTForm.FormStyle:=fsStayOnTop else FTForm.FormStyle:= fsNormal;
end;

procedure TFTForm.RightIndMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FDragOfs := (TLabel(Sender).Width div 2);
  TLabel(Sender).Left := TLabel(Sender).Left+X-FDragOfs;
  FDragging := True;
end;

procedure TFTForm.RightIndMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if FDragging then
    TLabel(Sender).Left :=  TLabel(Sender).Left+X-FDragOfs
end;

function  mycos(var Calc : TFormulaCalc):TCalcItem;
begin
 Application.MessageBox('This is runtime replacement for COS function!','New COS function',MB_ICONINFORMATION);
 setN(result,cos(Calc.TopN));
end;

procedure TFTForm.FormShow(Sender: TObject);
var
  i,j:integer;
begin

 path := ExtractFilePath(Paramstr(0));
 PageControl1.ActivePageIndex := 0;

 Sheet.RowCount:=RowCnt+1; //0-RC
 for i:=1 to 26 do Sheet.Cells[i,0] := chr(ord('A')+i-1);
 for i:=1 to RowCnt do Sheet.Cells[0,i] := inttostr(i);   // 64
 for i:=1 to 26 do for j:=1 to RowCnt do formulas[i,j] := '';    //64
end;

type EvalException = class(Exception)
     end;

const XVAL = #160;







procedure TFTForm.Eval;
var
  i,j,it,Dec:integer;
  flag : boolean;
  Val:double;
begin

  if Dec4.checked then    Dec:=4 else Dec:=3;


 for i:=1 to 26 do
  for j:=1 to RowCnt do      //  64
//   Sheet.cells[i,j] := XVAL;                                        //PJ
   if (formulas[i,j]<>'') and ((formulas[i,j][1] = '=')or(formulas[i,j][1] = '#')) then Sheet.cells[i,j] := XVAL
   else Sheet.Cells[i,j] := formulas[i,j];

 for it:=1 to 100 do
 begin
  flag := true;
  for i:=1 to 26 do
   for j:=1 to RowCnt do       // 64
   begin
    if formulas[i,j] = '' then Sheet.Cells[i,j] := ''
    else
    begin
      if formulas[i,j][1] = '=' then
        begin
          try
            Sheet.Cells[i,j] := FloatToStrF(strToFloatP(Excel.ComputeStr(copy(formulas[i,j],2,length(formulas[i,j])-1))), ffFixed, 8, Dec);
          except
           on EvalException do flag := false;
           on Exception do
            begin
              //  ShowMessage('i:'+inttostr(i)+'  j:'+inttostr(i)+' f:'+formulas[i,j]);
              //  raise;// EvalException.Create('i:'+inttostr(i)+'  j:'++inttostr(i)+' f:'+formulas[i,j]);

            end;
          end
        end
//PJ
      else if formulas[i,j][1] = '#' then
        begin
          try
            Sheet.Cells[i,j] := FloatToStrF(strToFloatP(ArtP2.ComputeStr(copy(formulas[i,j],2,length(formulas[i,j])-1))), ffFixed, 8, Dec);
          except
           on EvalException do flag := false;
           on Exception do
            begin
              // showMessage('i:'+inttostr(i)+'  j:'+inttostr(i)+' f:'+formulas[i,j]);
             //  raise ;//EvalException.Create('i:'+inttostr(i)+'  j:'++inttostr(i)+' f:'+formulas[i,j]);
            end;
          end
        end
      else Sheet.Cells[i,j] := formulas[i,j];

    end;
   end;
  if flag then break;
 end;

// if it >= 100 then Application.MessageBox('To many iteration, calculation stoped.','Sheet Calculation',mb_iconwarning);

end;





procedure ParseVarName(Vname : string; var i : integer; var j: integer);
begin
 i := 0;
 j := 0;
 Vname := Uppercase(Vname);
 if length(Vname) < 2 then  exit;
 if not (vname[1] in ['A'..'Z']) then exit;
 i := ord(vname[1]) - ord('A') + 1;
 j := strtointdef(copy(vname,2,length(vname)-1),0)
end;

procedure TFTForm.SelSPVClick(Sender: TObject);
begin
 lblSPV.Caption:=SPV[SelSPV.ItemIndex+1];
end;

procedure TFTForm.SheetClick(Sender: TObject);
begin

 lblLine.Caption:=inttostr(sheet.row);
 btnDelLine.Enabled:=sheet.Row>0;


 ftext.Text := formulas[sheet.col,sheet.row];
end;

procedure TFTForm.ftextEnter(Sender: TObject);
begin
//ftext.Items.
end;

procedure TFTForm.ftextKeyPress(Sender: TObject; var Key: Char);
begin
 ftext.Color:=clYellow;
 if Key = #13 then
 begin
  formulas[sheet.col,sheet.row] := ftext.text;
  Eval;
  ActiveControl := Sheet;
  ftext.Color:=clCream;
 end
 else if key = #27 then
 begin
  ftext.text := formulas[sheet.col,sheet.row];
  ActiveControl := Sheet;
  ftext.Color:=clCream;
 end
end;




procedure TFTForm.SheetKeyPress(Sender: TObject; var Key: Char);
begin
 ActiveControl := ftext;
 PostMessage(ftext.Handle, WM_KEYDOWN, VkKeyScan(Key), 0);
end;



procedure TFTForm.SheetKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
 if key=VK_DELETE then
 begin
   formulas[sheet.col,sheet.row] := '';
   Eval;
   SheetClick(Self);
 end;

end;

procedure TFTForm.ExcelGetVarsCount(Vname: String; var count: Integer; wantnumber: Boolean);
var rpos,i,j,i1,j1,i2,j2,p : integer;
    s : string;
begin
  rangename := Vname;
  rpos := pos(':',Vname);
  if rpos > 0 then
  begin
   s := copy(vname,1,rpos-1);
   ParseVarName(s,i,j);
   if (i=0) or (j=0) then raise Exception.Create('Error in SpreadSheet formula!');
   s := copy(vname,rpos+1,length(vname)-rpos);
   ParseVarName(s,i1,j1);
   if (i1=0) or (j1=0) then raise Exception.Create('Error in SpreadSheet formula!');
   count := (i1-i+1)*(j1-j+1);
   setlength(range,count);
   p := 0;
   for i2:=i to i1 do
    for j2:=j to j1 do
    begin
     if wantnumber then
     begin
      if sheet.Cells[i2,j2] = XVAL then raise EvalException.Create('Just press F9 :) 001');
      try
       range[p] := floattostr(strToFloatP(sheet.Cells[i2,j2]));
       inc(p);
      except
       dec(count);
      end;
     end
     else
     begin
      range[p] := sheet.Cells[i2,j2];
      if range[p] = XVAL then  raise EvalException.Create('Just press F9 :) 002');
      inc(p);
     end
    end;
    if (count = 0) and wantnumber then
    begin
     count := 1;
     setlength(range,1);
     range[0] := '0';
    end;
  end
  else
  begin
    ParseVarName(vname,i,j);
    if (i=0) or (j=0) then
     raise Exception.Create('Error in SpreadSheet formula!');
    count := 1;
    setlength(range,1);
    range[0] := sheet.Cells[i,j];
    if range[0] = XVAL then  raise EvalException.Create('Just press F9 :) 003');
  end;
end;

procedure TFTForm.ExcelGetVarValue(Vname: String; n: Integer; var DResult:double;  var Val: String; wantnumber: Boolean);
var cnt : integer;
begin
 if rangename <> vname then ExcelGetVarsCount(vname,cnt,wantnumber);
 Val := range[n];
end;

procedure TFTForm.SheetDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
begin

  if (Acol>0) and (ARow >0) then       //eredmény oszlop
          Sheet.Canvas.Brush.Color := clInfobk;//$ffa0a0;

  if (Acol=10) and (ARow >0)then       //eredmény oszlop
  begin
   Sheet.Canvas.Brush.Color := clskyBlue;//külsõ méretek érdesség
   Sheet.Canvas.FillRect(Rect);
  end else if (Acol=8) and (ARow >0) and (ARow<=ERowCount)then       //eredmény oszlop
  begin
   Sheet.Canvas.Brush.Color := clMoneyGreen;//$00CEE3CE;
   Sheet.Canvas.FillRect(Rect);
  end else if (Acol=3) and (ARow >0) then
  begin
   Sheet.Canvas.Brush.Color := $00FFFF8A;//$00CEE3CE;
   Sheet.Canvas.FillRect(Rect);
  end else if (Acol>1) and (ARow >0) and  (formulas[Acol,Arow] <> '') and ( length(Sheet.cells[Acol,Arow])<2) then    //
  begin
   Sheet.Canvas.Brush.Color := $00E2C6FF;
   Sheet.Canvas.FillRect(Rect);
//  end else if (Acol=6) and (formulas[Acol,Arow] <> '') then    //kalibrált méret
  end else if (Acol=5) and (formulas[Acol,Arow] <> '') then    //kalibrált méret
  begin
   Sheet.Canvas.Brush.Color := clYellow;
   Sheet.Canvas.FillRect(Rect);
  end;




  Sheet.Canvas.Font.color := clblack;
  if (Acol = 8)and (Arow>0) then
   Sheet.Canvas.Font.Style := [fsbold]
  else
   Sheet.Canvas.Font.Style := [];

  Sheet.Canvas.FillRect(Rect);
  if (Acol>2)and (ARow>0) then
      begin
        SetTextAlign(Sheet.Canvas.Handle, TA_RIGHT);
        Rect.Left := Rect.Left+1;
        Rect.top := Rect.top+1;
        Rect.bottom := Rect.bottom-1;
        rect.Right := Rect.Right-1;
        Sheet.Canvas.TextRect(Rect,Rect.right-5, rect.top,Sheet.Cells[Acol,Arow]);
     end else
       begin
        SetTextAlign(Sheet.Canvas.Handle, TA_Left);
        Rect.Left := Rect.Left+1;
        Rect.top := Rect.top+1;
        Rect.bottom := Rect.bottom-1;
        rect.Right := Rect.Right-1;
        Sheet.Canvas.TextRect(Rect,Rect.Left+5, rect.top,Sheet.Cells[Acol,Arow]);
     end;


  if gdFocused in State then  Sheet.Canvas.DrawFocusRect(Rect);
end;


procedure TFTForm.SheetDblClick(Sender: TObject);
begin
 if (Sheet.col=1) then exit;   //PJ!!!

 ActiveControl := ftext;
end;

end.
