unit MetrixFormula;

interface



uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Grids, ImgList, jpeg,
  ExtCtrls, Menus, ActnList,
  Buttons,formula, strutils,EZCrypt, SDL_rchart;      //    ToolWin,  SDL_rchart,

const
  RowCnt=99;

type
  TFormulaForm = class(TForm)
    PageControl1: TPageControl;
    TabSheet5: TTabSheet;
    Panel1: TPanel;
    Label18: TLabel;
    Sheet: TStringGrid;
    Excel: TArtFormula;
    Button5: TButton;
    PJTest: TTabSheet;
    Label30: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    btnEval: TButton;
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
    btnChart: TButton;
    edtSa: TEdit;
    Label5: TLabel;
    cbClearGraf: TCheckBox;
    edtY0: TEdit;
    Label9: TLabel;
    Label10: TLabel;
    edtDY: TEdit;
    lblFile: TLabel;
    btnClearLog: TButton;
    SelSPV: TRadioGroup;
    lblSPV: TLabel;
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
    procedure Button5Click(Sender: TObject);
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



  private
    FFileName: string;
    FDragOfs: Integer;
    FDragging: Boolean;
    formulas : array [1..26] of array [1..RowCnt] of string;      //  64
    rangename : string;
    range : array of string;

  public
   Run, debug, wait, gotoline : boolean;
   path, callback : string;
   line : integer;
   ERow,ECol:integer;
   procedure Eval;
   property FileName : string read FFileName write FFileName;

    { Public declarations }
  end;

var
 FormulaForm: TForm;

 SFTabla : array [1..201] of array [-10..200] of double;
 Wind:array[0..200] of double;

 First:boolean=true;
 VarCnt:integer;
 SensorNr: integer;
 SourceIdx:integer=1;
 DestIdx:integer=1;
 mx:integer=100;

 const
 SPV:string='SPV';
implementation

{$R *.dfm}
{$POINTERMATH ON}


//function myutesP(var Calc : TFormulaCalc):TCalcItem;
//var
//  utesSzamolt:double;
//begin
//  utesSzamolt:=333.4;
//  setN(result,utesSzamolt);
//end;
//
//function myTestP(var Calc : TFormulaCalc):TCalcItem;
//var
//  utesSzamolt:double;
//begin
//  utesSzamolt:=Calc.ItemN[1]*Calc.ItemN[2];        // utesSzamolt:=333.4;
//  setN(result,utesSzamolt);
//end;
//
//function myDiaSS(var Calc : TFormulaCalc):TCalcItem;
//var
//i,Sa,Sb:integer;
//SSResult:double;
//begin
// with FormulaForm  do
//if cbNaplo.checked then
//     begin
//        Label2.Caption:=Calc.ItemS[0]+' ' +Calc.ItemS[1]+' ' +Calc.ItemS[2]+' ' +Calc.ItemS[3]+' ' + Calc.ItemS[4]+' '+ Calc.ItemS[5];//+' '+ Calc.ItemS[7];
//        Memo1.Lines.Append('Senzor:'+{Calc.ItemS[2])+} '  $i:' +floattostr(Calc.ItemN[1])+'  val:' + floattostr(Calc.ItemN[0]));
//     end;
//
//end;



function Comment(var s : string; var rd:integer;var com:integer):boolean;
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
rd,wr,pSen,pC1,pC2:integer;
cmd,su:string;
com:integer;
clast:char;
begin
 with FormulaForm  do
try
  su:=s;
  wr:=0;
  com:=0;
  su:='';
  clast:=#0;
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
              cmd:=cmd+'for $idx:=1;$idx<=200;$idx++ do'+#13+#10+' SCOPY'+s[rd+6]; //SPV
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
            Application.MessageBox(pchar(E.Message),'Error',mb_iconstop);
            Memo1.Lines.Append(S+' error pos:'+inttostr(ArtP2.ErrStrPos));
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
  Sa,Last,idx:integer;
begin
  Sa:= Trunc(Calc.ItemN[2]);     //FN Szenzor nr
  idx:=Trunc(Calc.ItemN[1]);
  SourceIdx:=idx;

  if (Sa>200)or (Sa<0) then  raise Exception.Create('E3: SPF index error (0~200):'+Calc.ItemS[2]+Calc.ItemS[1]+','+Calc.ItemS[0]);

  SFTabla[Sa,Idx]:=Calc.ItemN[0];

  FormulaForm.lblVal2.caption:=' Copy OK ';
  if FormulaForm.cbNaplo.checked then
        FormulaForm.Memo1.Lines.Append('    SET SNr:'+inttostr(Sa)+' Idx:'+inttostr(Idx)+'  '+FormulaForm.lblVal.caption);

end;
function myCopyS(var Calc : TFormulaCalc):TCalcItem;
begin
  Result:=myCopyF(Calc);
end;
function myCopyP(var Calc : TFormulaCalc):TCalcItem;
begin
  Calc.ItemN[2]:=50+Calc.ItemN[2];
  Result:=myCopyF(Calc);
end;
function myCopyV(var Calc : TFormulaCalc):TCalcItem;
begin
  Calc.ItemN[2]:=100+Calc.ItemN[2];
  Result:=myCopyF(Calc);
end;

//moving avg filter Sensor
//MAVGFilterV(1,100,10);  V1=avg(hossz, ablak,ismétlés)
function myAtlagFilterF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,Last:integer;
  w,rep:integer;             //Median window
  offs,j,k:integer;
  temp:double;
  mcnt:integer;          //aktuálisnál nagyobb elemek száma
  ecnt:integer;          //a ktuálissal egyenlõ elemek száma
begin
  Sa:=  Trunc(Calc.ItemN[3])+S0;  //Source, Dest Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E7: SPF index error (0~200): Rep:'+Calc.ItemS[3]+', window:'+Calc.ItemS[2]+', mintaszám:'+Calc.ItemS[1]+', szenzor'+Calc.ItemS[0]);
  Last:=Trunc(Calc.ItemN[2]);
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
 FormulaForm.lblVal2.caption:=' Moving avg Ok: '+Calc.ItemS[2]+','+Calc.ItemS[1]+','+Calc.ItemS[0];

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
  Last:=Trunc(Calc.ItemN[1]);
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

 FormulaForm.lblVal2.caption:=' Median filter Ok: '+Calc.ItemS[2]+','+Calc.ItemS[1]+','+Calc.ItemS[0];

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
  Sa,Last:integer;
  j:integer;
  a,sum:double;
begin
  Sa:=  Trunc(Calc.ItemN[2])+S0;  //Source, Dest Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E8: SPF index error (0~200): Rep:'+Calc.ItemS[3]+', window:'+Calc.ItemS[2]+', mintaszám:'+Calc.ItemS[1]+', szenzor'+Calc.ItemS[0]);
  Last:=Trunc(Calc.ItemN[1]);
  a:=Calc.ItemN[0];
  sum:=0;
  for j := 1 to Last- 1 do
       begin
          sum := a*Sum +(1-a)* SFTabla[Sa,j+1];
          SFTabla[Sa,j]:=sum;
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

//
function MyButterFilterF(var Calc : TFormulaCalc;S0:integer):TCalcItem;
var
  Sa,Last:integer;
  j:integer;
begin
  Sa:=  Trunc(Calc.ItemN[2])+S0;  //Source, Dest Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E7: SPF index error (0~200): Rep:'+Calc.ItemS[3]+', window:'+Calc.ItemS[2]+', mintaszám:'+Calc.ItemS[1]+', szenzor'+Calc.ItemS[0]);
  Last:=Trunc(Calc.ItemN[1]);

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
  for idx:=idx to Trunc(Calc.ItemN[0]) do
      if SFTabla[Sa,Idx] < min then min:=SFTabla[Sa,Idx];

 setN(result,min);
 //Tablaba('Min',min);
 FormulaForm.lblVal.caption:='Min: ';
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
  for idx:=idx to Trunc(Calc.ItemN[0]) do
      if SFTabla[Sa,Idx] > max then max:=SFTabla[Sa,Idx];

 setN(result,max);
 FormulaForm.lblVal.caption:='Max: ';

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
  Last:=Trunc(Calc.ItemN[0]);
  max:=SFTabla[Sa,Idx];
  min:=max;
  for idx:=idx to Last do
      if SFTabla[Sa,Idx] > max then max:=SFTabla[Sa,Idx]
       else if SFTabla[Sa,Idx] < min then min:=SFTabla[Sa,Idx];

 Delta:=max-min ;
 setN(result,Delta);
// Tablaba('Delta',Delta);
 FormulaForm.lblVal.caption:='Delta: ';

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
  Last:=Trunc(Calc.ItemN[0]);
  avg:=0;
  n:=0;
  for idx:=idx to Last do
    begin
       avg:=avg+ SFTabla[Sa,Idx];
       inc(n);
    end;
  if n>0 then avg:=avg/n;
 setN(result,avg);

// Tablaba('Átlag',avg);
 FormulaForm.lblVal.caption:='Átlag: ';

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
  i,k,j:integer;
  temp:double;
  mcnt:integer;          //aktuálisnál nagyobb elemek száma
  ecnt:integer;          //a ktuálissal egyenlõ elemek száma
begin
  Sa:= Trunc(Calc.ItemN[2])+S0;  //FN Szenzor nr
  if (Sa>200)or (Sa<0) then  raise Exception.Create('E6: SPF index error (0~200):'+Calc.ItemS[2]+Calc.ItemS[1]+','+Calc.ItemS[0]);

  idx:=Trunc(Calc.ItemN[1]);
  Last:= Trunc(Calc.ItemN[0]);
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

 //temp:=wind[tem];
 setN(result,temp);

// Tablaba('Median',temp);
 FormulaForm.lblVal.caption:='Median: ';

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

procedure TFormulaForm.InitFormula(Sender: TObject);
var
i,j:integer;
begin
    SPRandom(nil);
    ArtP2.AddUserFunction('SensorS', 3,myCopyS, nil,false,true);
    ArtP2.AddUserFunction('SensorP', 3,myCopyP, nil,false,true);
    ArtP2.AddUserFunction('SensorV', 3,myCopyV, nil,false,true);

    ArtP2.AddUserFunction('SCOPY',   3,myCopyF, nil,false,true);
    ArtP2.AddUserFunction('SCOPYS',  3,myCopyS, nil,false,true);
    ArtP2.AddUserFunction('SCOPYP',  3,myCopyP, nil,false,true);
    ArtP2.AddUserFunction('SCOPYV',  3,myCopyV, nil,false,true);

    ArtP2.AddUserFunction('minS', 3,myminS, nil,false,true);      //F100, 2, D[x]= F100[x]
    ArtP2.AddUserFunction('minP', 3,myminP, nil,false,true);      //F100, 2, D[x]= F100[x]
    ArtP2.AddUserFunction('minV', 3,myminV, nil,false,true);      //F100, 2, D[x]= F100[x]

    ArtP2.AddUserFunction('maxS', 3,mymaxS, nil,false,true);      //min fv call back, pl. ütés számítás
    ArtP2.AddUserFunction('maxP', 3,mymaxP, nil,false,true);      //min fv call back, pl. ütés számítás
    ArtP2.AddUserFunction('maxV', 3,mymaxV, nil,false,true);      //min fv call back, pl. ütés számítás

    ArtP2.AddUserFunction('deltaS', 3,mydeltaS, nil,false,true);  //max-min
    ArtP2.AddUserFunction('deltaP', 3,mydeltaP, nil,false,true);  //max-min
    ArtP2.AddUserFunction('deltaV', 3,mydeltaV, nil,false,true);  //max-min

    ArtP2.AddUserFunction('atlagS', 3,myavgS, nil,false,true);    //átlag
    ArtP2.AddUserFunction('atlagP', 3,myavgP, nil,false,true);    //átlag
    ArtP2.AddUserFunction('atlagV', 3,myavgV, nil,false,true);    //átlag

    ArtP2.AddUserFunction('MedianS', 3,myMedianS, nil,false,true);    //átlag
    ArtP2.AddUserFunction('MedianP', 3,myMedianP, nil,false,true);    //átlag
    ArtP2.AddUserFunction('MedianV', 3,myMedianV, nil,false,true);    //átlag

    ArtP2.AddUserFunction('AtlagFilterS', 4,myAtlagFilterS, nil,false,true);
    ArtP2.AddUserFunction('AtlagFilterP', 4,myAtlagFilterP, nil,false,true);
    ArtP2.AddUserFunction('AtlagFilterV', 4,myAtlagFilterV, nil,false,true);

    ArtP2.AddUserFunction('MMedianFilterS', 3,myMedianFilterS, nil,false,true);
    ArtP2.AddUserFunction('MMedianFilterP', 3,myMedianFilterP, nil,false,true);
    ArtP2.AddUserFunction('MMedianFilterV', 3,myMedianFilterV, nil,false,true);

    ArtP2.AddUserFunction('LPFilterS', 3,myLPFilterS, nil,false,true);
    ArtP2.AddUserFunction('LPFilterP', 3,myLPFilterP, nil,false,true);
    ArtP2.AddUserFunction('LPFilterV', 3,myLPFilterV, nil,false,true);

    ArtP2.AddUserFunction('ButterFilterS', 3,myButterFilterS, nil,false,true);
    ArtP2.AddUserFunction('ButterFilterP', 3,myButterFilterP, nil,false,true);
    ArtP2.AddUserFunction('ButterFilterV', 3,myButterFilterV, nil,false,true);


    for i:=1 to 26 do Sheet.Cells[i,0] := chr(ord('A')+i-1);
    for i:=1 to 64 do Sheet.Cells[0,i] := inttostr(i);
    for i:=1 to 26 do for j:=1 to 64 do formulas[i,j] := '';

    Sheet.ColWidths[0] := 32;
    Sheet.ColWidths[1] := 90;
end;
procedure TFormulaForm.MeresTest(Sender: TObject);
begin
  if sender=btnRandomSP then  SPRandom(nil);
   P_fillClick(btnPRG); //virtuális szezorok frisszítése
   P_Eval(btnEval);
end;

//bõvítve  Get avg  Sx, Px, Fx
procedure TFormulaForm.P_fillClick(Sender: TObject);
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
  if         sender=btnFN1 then s:=edtFN1.Text              //lekérfezés
     else if sender=btnFeldolg then s:=edtFeldolgoz.Text
     else if sender=btnFN2 then s:=edtFN2.Text
     else if sender=btnPRG then s:=edtPRG.Text
     else if sender=btnMem2 then s:=Memo2.Lines.Text;


   Memo2.Lines.Clear;
   Memo2.Lines.Add(s);

  if (leftstr(s,2)='--')or (length(s)<1) then exit;

  ss:=myProcs(s);
  if (sender=btnFN1) or (sender=btnFN2) then
      begin
        ss:=FloatToStrF(strtofloat(ss), ffFixed, 8, 6);
        lblVal.Caption:=lblVal.Caption+FloatToStrF(strtofloat(ss), ffFixed, 8, 6);
      end;


  lblTime.Caption:='time: '+formatdatetime('ss:zzz',time-t1);

 end;

procedure TFormulaForm.P_GetVal(Vname: string; n: Integer; var DResult:double; var Val: string; wantnumber: Boolean);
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
   'F':begin
          Dresult:=SFTabla[Sa+100,SourceIdx];  //Function
       end;
  end;

  if FormulaForm.cbNaplo.checked then
        FormulaForm.Memo1.Lines.Append('1:GetVal'+'Vn:'+Vname+'  SNr:'+inttostr(Sa)+ ' idx:'+inttostr(SourceIdx)+' val:'+floattostr(DResult));

end;

procedure TFormulaForm.P_GetVarCount(Vname: string; var count: Integer; wantnumber: Boolean);

begin
 with FormulaForm do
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

procedure TFormulaForm.btnChartClick(Sender: TObject);
var
c,h :integer;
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
    RChart1.DataColor:=clred;
    for c:=1 to mx do
      begin
        d:=(SFTabla[Sa,c]);
        RChart1.DrawTo(c,d);
      end;

    RChart1.ShowGraf;

    RChart1.DataColor:=clblack;

end;

procedure TFormulaForm.P_clearSheet(Sender: TObject);
var
col,row:integer;
begin
      for col:=1 to 26 do
        for row:=1 to RowCnt do     //   64
          begin
            Formulas[Col,Row]:='';
          end;
      ftext.Text:='';
Eval;
end;

procedure TFormulaForm.P_eval(Sender: TObject);
begin
  Eval;
  SheetClick(Self);
end;

procedure TFormulaForm.P_LoadSheetClick(Sender: TObject);
var
  F: TextFile;
  FileName:string;
  col, row: Integer;
  TmpStr: string;
begin

//Load formula
  FileName:='Formula.txt';
  lblFile.Caption:='Load:'+ FileName;

  AssignFile(F, FileName);
  Reset(F);
  Readln(F, TmpStr);
  if TmpStr='FSH' then
    begin
       Readln(F,col,row);

      for col:=1 to 26 do
        for row:=1 to RowCnt  do   Formulas[Col,Row]:='';   //  64

      while not Eof(F)do
        try
            Readln(F,Col,Row,TmpStr);
            if TmpStr[1]=' ' then TmpStr:=Copy(TmpStr,2,1000);
            Formulas[Col,Row]:=TmpStr;
        except;end;
    end;

  CloseFile(F);
  Eval;
  lblFile.Caption:='Load: Ok';
end;

procedure TFormulaForm.P_SaveSheetClick(Sender: TObject);
var
  F: TextFile;
  Col, Row: Integer;
  FileName:string;

begin
  FileName:='Grid.txt';
  AssignFile(F, FileName);
  Rewrite(F);
  Writeln(F,'LSH',' ',sheet.ColCount,' ',sheet.RowCount);
  for Col:=1 to sheet.ColCount-1 do
    for Row:=1 to sheet.RowCount-1 do
      if length(sheet.Cells[Col,Row])>0 then
            Writeln(F,Col,' ',Row,' ',sheet.Cells[Col,Row]);
  CloseFile(F);




  FileName:='Formula.txt';
  AssignFile(F, FileName);
  Rewrite(F);
  Writeln(F,'FSH');
  Writeln(F,26,' ',RowCnt);       //  64

   for Col:=1 to 26 do
   for Row:=1 to RowCnt do           //64
          try
            if (formulas[Col,Row][1] <> '')then Writeln(F,Col,' ',Row,' ',formulas[Col,Row]);     //TAB
          except;  end;


   CloseFile(F);

end;

procedure TFormulaForm.FormCreate(Sender: TObject);
begin
  btnBetoltesClick(sender); //Mérés feldolgozó Prg betöltés
  InitFormula(sender);      // formula és Excel sheet inicializálás
  P_LoadSheetClick(sender); // excel tábla betöltés
end;

procedure TFormulaForm.btnClearLogClick(Sender: TObject);
begin
Memo1.Lines.Clear;
end;

procedure TFormulaForm.btnMentesClick(Sender: TObject);
var
MI: TMemoryStream;
begin
  if fileexists('FormulaPRG.txt') then  edtPrg.Lines.SaveToFile('FormulaPRG.txt');

  try
    MI:=TMemoryStream.Create;
    edtPrg.Lines.SaveToStream(MI);
    EncryptNSave('PRG.cry',MI);
  finally
    MI.Free;
  end;


end;

procedure TFormulaForm.btnBetoltesClick(Sender: TObject);
var
MO: TMemoryStream;
begin
  if fileexists('FormulaPRG.txt') then
    begin
      edtPrg.Lines.LoadFromFile('FormulaPRG.txt');
      exit;
    end;


  if fileexists('PRG.cry') then // edtPrg.Lines.LoadFromFile('PRG.cry');
  try
    MO := TMemoryStream.Create;
    LoadNDecrypt('PRG.cry',MO);
    edtPrg.Lines.LoadFromStream(MO);
  finally
    MO.Free;
  end;


end;

procedure TFormulaForm.btnSinusClick(Sender: TObject);
var
Sen,Spoz:integer;
Val:double;
begin
    //for Sen:=1 to 20 do
    Sen:=strtoint(edtSinus.Text);
      for Spoz:=1 to 200 do
        SFTabla[Sen,Spoz]:= random(1000)/1000-0.5+0.5*sin(2*pi*spoz/100);
end;

procedure TFormulaForm.SPRandom(Sender: TObject);
var
Sen,Spoz:integer;
Val:double;
begin
    for Sen:=1 to 20 do
      for Spoz:=1 to 200 do
        begin
          SFTabla[Sen,Spoz]:=    random-0.5;  //+/- 0.5mm
          SFTabla[Sen+50,Spoz]:= random-0.5;  //+/- 0.5mm
        end;
end;

procedure TFormulaForm.Button5Click(Sender: TObject);
begin
application.Terminate;
end;

procedure TFormulaForm.Button6Click(Sender: TObject);
begin
 RChart1.ClearGraf;
end;

procedure TFormulaForm.cbClearGrafClick(Sender: TObject);
begin
if cbClearGraf.checked then  RChart1.ClearGraf;
end;

procedure TFormulaForm.RightIndMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FDragOfs := (TLabel(Sender).Width div 2);
  TLabel(Sender).Left := TLabel(Sender).Left+X-FDragOfs;
  FDragging := True;
end;

procedure TFormulaForm.RightIndMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if FDragging then
    TLabel(Sender).Left :=  TLabel(Sender).Left+X-FDragOfs
end;

function  mycos(var Calc : TFormulaCalc):TCalcItem;
begin
 Application.MessageBox('This is runtime replacement for COS function!','New COS function',MB_ICONINFORMATION);
 setN(result,cos(Calc.TopN));
end;

procedure TFormulaForm.FormShow(Sender: TObject);
var
  i,j:integer;
begin

 path := ExtractFilePath(Paramstr(0));
 PageControl1.ActivePageIndex := 0;

 Sheet.RowCount:=RowCnt+1; //0-RC
 for i:=1 to 26 do Sheet.Cells[i,0] := chr(ord('A')+i-1);
 for i:=1 to RowCnt do Sheet.Cells[0,i] := inttostr(i);   // 64
 for i:=1 to 26 do for j:=1 to RowCnt do formulas[i,j] := '';    //64
// Eval;
// SheetClick(Self);
end;

type EvalException = class(Exception)
     end;

const XVAL = #160;

procedure TFormulaForm.Eval;
var i,j,it:integer;
    flag : boolean;
begin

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
           Sheet.Cells[i,j] := Excel.ComputeStr(copy(formulas[i,j],2,length(formulas[i,j])-1))
          except
           on EvalException do flag := false;
           on Exception do raise;
          end
        end
//PJ
      else if formulas[i,j][1] = '#' then
        begin
          try
            Sheet.Cells[i,j] := FloatToStrF(strtofloat(ArtP2.ComputeStr(copy(formulas[i,j],2,length(formulas[i,j])-1))), ffFixed, 8, 6);
          except
           on EvalException do flag := false;
           on Exception do raise;
          end
        end
      else Sheet.Cells[i,j] := formulas[i,j];

    end;
   end;
   if flag then break;
 end;

 if it >= 100 then Application.MessageBox('To many iteration, calculation stoped.','Sheet Calculation',mb_iconwarning);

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

procedure TFormulaForm.SelSPVClick(Sender: TObject);
begin
 lblSPV.Caption:=SPV[SelSPV.ItemIndex+1];
end;

procedure TFormulaForm.SheetClick(Sender: TObject);
begin
 ftext.Text := formulas[sheet.col,sheet.row];
end;

procedure TFormulaForm.ftextEnter(Sender: TObject);
begin
//ftext.Items.
end;

procedure TFormulaForm.ftextKeyPress(Sender: TObject; var Key: Char);
begin
 if Key = #13 then
 begin
  formulas[sheet.col,sheet.row] := ftext.text;
  Eval;
  ActiveControl := Sheet;
 end
 else if key = #27 then
 begin
  ftext.text := formulas[sheet.col,sheet.row];
  ActiveControl := Sheet;
 end
end;




procedure TFormulaForm.SheetKeyPress(Sender: TObject; var Key: Char);
begin
 ActiveControl := ftext;
 PostMessage(ftext.Handle, WM_KEYDOWN, VkKeyScan(Key), 0);
end;

procedure TFormulaForm.SheetKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
 if key=VK_DELETE then
 begin
   formulas[sheet.col,sheet.row] := '';
   Eval;
   SheetClick(Self);
 end;

end;

procedure TFormulaForm.ExcelGetVarsCount(Vname: String; var count: Integer; wantnumber: Boolean);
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
       range[p] := floattostr(strtofloat(sheet.Cells[i2,j2]));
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

procedure TFormulaForm.ExcelGetVarValue(Vname: String; n: Integer; var DResult:double;  var Val: String; wantnumber: Boolean);
var cnt : integer;
begin
 if rangename <> vname then ExcelGetVarsCount(vname,cnt,wantnumber);
 Val := range[n];
end;

procedure TFormulaForm.SheetDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
  if [gdSelected] = State then
  begin
   Sheet.Canvas.Brush.Color := $ffa0a0;
   Sheet.Canvas.FillRect(Rect);
  end ;
//  else if (Acol in [2,3]) and (ARow in [1..7]) then
//  begin
//   Sheet.Canvas.Brush.Color := $f0f0f0;
//   Sheet.Canvas.FillRect(Rect);
//  end;



  Sheet.Canvas.Font.color := clblack;
  if Acol = 1 then
   Sheet.Canvas.Font.Style := [fsbold]
  else
   Sheet.Canvas.Font.Style := [];
  Rect.Left := Rect.Left+1;
  Rect.top := Rect.top+1;
  Rect.bottom := Rect.bottom-1;
  rect.Right := Rect.Right-1;
  Sheet.Canvas.TextRect(Rect,Rect.Left, rect.top,Sheet.Cells[Acol,Arow]);
  if gdFocused in State then  Sheet.Canvas.DrawFocusRect(Rect);
end;

procedure TFormulaForm.SheetDblClick(Sender: TObject);
begin
 ActiveControl := ftext;
end;

end.

