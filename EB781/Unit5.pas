{$OPTIMIZATION OFF}
unit Unit5;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, ValEdit, StdCtrls, CheckLst, ExtCtrls, UnitIoSettings, IniFiles, formMain;

type
  TForm5 = class(TForm)

    PLCO: TStringGrid;
    Button1: TButton;
    Label3: TLabel;
    OP80Grp: TGroupBox;
    lblCnt: TLabel;
    Robot_Input_box: TCheckListBox;
    Robot_Out_box: TCheckListBox;
    Robot_Direct_out: TCheckBox;
    Robot_IO_Box: TGroupBox;
    GroupBox1: TGroupBox;
    PLC_Direct_Out: TCheckBox;
    PLC_Out_Box: TCheckListBox;
    PLC_Input_box: TCheckListBox;
    PLC_Direct_Input: TCheckBox;
    DMC_Box: TGroupBox;
    DMC: TEdit;
    Label4: TLabel;
    DMC_Send: TButton;
    Robot_Direct_Input: TCheckBox;
    Label1: TLabel;
    STAPos: TLabel;
    lblIndexHiba: TLabel;
    AnalogIN: TStringGrid;
    MotorST: TStringGrid;
    Label5: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    PLCExtended: TPanel;
    MinMax: TButton;
    TCurrent: TLabel;
    Panel1: TPanel;
    Label8: TLabel;
    Label7: TLabel;
    Panel2: TPanel;
    TPressure: TLabel;
    Panel12: TPanel;
    lblTMPTemp: TLabel;
    Label87: TLabel;
    Label9: TLabel;
    PLCIN_ON: TCheckListBox;
    PLCIN_OFF: TCheckListBox;
    GroupBox2: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    PLCOUT_ON: TCheckListBox;
    PLCOUT_OFF: TCheckListBox;
    RobotIN_ON: TCheckListBox;
    RobotIN_OFF: TCheckListBox;
    RobotOUT_ON: TCheckListBox;
    RobotOUT_OFF: TCheckListBox;
    Label10: TLabel;
    Panel3: TPanel;
    lblMotorCnt: TLabel;
    btnIoSettings: TButton;

    procedure PLCODrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect;
      State: TGridDrawState);
    procedure Button1Click(Sender: TObject);
    procedure Robot_Direct_outClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure PLC_Direct_OutClick(Sender: TObject);
    procedure PLC_Direct_InputClick(Sender: TObject);
    procedure DMCSimulator(Sender: TObject);

    function  GetUjKod:boolean;
    procedure ResetUjkod;
    procedure Robot_Direct_InputClick(Sender: TObject);

  //  procedure PLC_Out_BoxClick(Sender: TObject);
    function  GetOutClick:integer;

    procedure MinMaxClick(Sender: TObject);
    procedure btrResetNameClick(Sender: TObject);
    procedure CRelativeClick(Sender: TObject);
    //PLC IN
    procedure PLCIN_ONClick(Sender: TObject);
    procedure PLCIN_OFFClick(Sender: TObject);
    procedure PLCSetIN_ON(Sender: TObject);
    procedure PLCSetIN_OFF(Sender: TObject);

    //PLC OUT
    procedure PLCOUT_OFFClick(Sender: TObject);
    procedure PLCOUT_ONClick(Sender: TObject);
    procedure PLCSetOUT_OFF(Sender: TObject);
    procedure PLCSetOUT_ON(Sender: TObject);

   //ROBOT IN
    procedure RobotIN_ONClick(Sender: TObject);
    procedure RobotIN_OFFClick(Sender: TObject);
    procedure R2IN_ON(Sender: TObject);
    procedure R2IN_OFF(Sender: TObject);

    procedure RobotOUT_ONClick(Sender: TObject);
    procedure RobotOUT_OFFClick(Sender: TObject);
    procedure R2OUT_ON(Sender: TObject);
    procedure R2OUT_OFF(Sender: TObject);
    procedure lblMotorCntDblClick(Sender: TObject);
    procedure btnIoSettingsClick(Sender: TObject);
    function readIoLayout():Boolean;




  private
    { Private declarations }
    PLCOutputs, PLCInputs, RobotInputs, RobotOutputs : String;
  public
    { Public declarations }
   procedure  PLCIN32(PIN:Uint64);
   procedure  PLCOUT16(POUT:Uint64);
  var
    Shot:boolean;
    OutClick:integer;
  //  RobotOutClick:integer;
    CRelClick:Boolean;

    PLCIN_SON:UInt64; //OR mask
    PLCIN_SOFF:UInt64; //AND mask

    PLCOUT_SON:UInt64; //OR mask
    PLCOUT_SOFF:UInt64; //AND mask

    ROBOTIN_SON:UInt64; //OR mask
    ROBOTIN_SOFF:UInt64; //AND mask

    ROBOTOUT_SON:UInt64; //OR mask
    ROBOTOUT_SOFF:UInt64; //AND mask


    PLC_DirectON:UInt64;



    ClearMCnt:boolean;

    Pass:boolean;

    iniPath : String;
    iniFile : TIniFile;
  end;

var
  Form5: TForm5;
  ujkod:boolean=false;
    PLCInputV2:boolean=true;


(*
   PLCOutputs = '"PLC kimenetek def.",'+
                '"O1 DarabBE",'+
                '"O2 DarabKI",'+
                '"O3 FF kikapcs.",'+
                '"O4 Levegõ BE",'+
                '"O5 ",'+
                '"O6 LeszorítóNYIT",'+
                '"O7 Központ oldás",'+
                '"O8 Tapintó??",'+
                '"O9 Világítás",'+
                '"O10 LEDG1",'+
                '"O11 LED StopG",'+
                '"O12 Elhúzás",'+
                '"O13 FelsõMfejLE",'+
                '"O14 FelsõMfejFEL",'+
                '"O15 LeszorítóZÁR",'+
                '"O16 Motor 2A"';


///////////////////////////
///  INPUTS
////////////////////////////


//  PLCInputs =  '"PLC bemenetek HH",'+
//                '"I1 db KINT",'+
//                '"I2 db BENT",'+
//                '"I3 ",'+
//                '"I4 ",'+
//                '"I5 FelsõMfejFENT",'+
//                '"I6 FelsõMfejLENT",'+
//                '"I7 LeszoritoNyitva",'+
//                '"I8 LeszoritoZarva",'+
//                '"I9 DarabUlek",'+
//                '"I10 EM OK",'+
//                '"I11 START NyG1",'+
//                '"I12 MérésStop NyG",'+
//                '"I13 Motor pozíció",'+
//                '"I14 ",'+
//                '"I15 ",'+
//                '"I16 ",'+
//                '"I17 ",'+
//                '"I18",'+
//                '"I19",'+
//                '"I20","I21","I22","I23","I24",'+
//                '"I25 Pbe",'+
//                '"I26 P1",'+
//                '"I27 P2",'+
//                '"I28 P3",'+
//                '"I29 P5",'+
//                '"I30 P6",'+
//                '"I31 P7",'+
//                '"I32 P8"';



   ROBOTOutputs ='"Robot kimenetek def.",'+
                 '"RO1 Üzemkész",'+
                 '"RO2 Jó darab",'+
                 '"RO3 Selejt",'+
                 '"RO4 Mérés folyamatban",'+
                 '"RO5 darab ülek foglalt",'+
                 '"RO6 Etalon ülék foglalt",'+
                 '"RO7 Valmin ülék foglalt",'+
                 '"RO8 Valmax ülék foglalt",'+
                 '"RO9 Etalon kérés",'+
                 '"RO10 Valmin kérés",'+
                 '"RO11 Valmax kérés",'+
                 '"RO12 Karantén",'+
                 '"RO13","RO14","RO15","RO16"';


   ROBOTInputs ='"Robot bemenetek def.",'+
                '"RI1 Mérés Start",'+
                '"RI2 Kalib.Start",'+
                '"RI3 Valmin. Start",'+
                '"RI4 Valmax. Start",'+
                '"RI5 Studer 1",'+
                '"RI6 Studer 2",'+
                '"RI7",'+
                '"RI8","RI9","RI10","RI11","RI12","RI13","RI14","RI15","RI16"';

*)

implementation

{$R *.dfm}


function  TForm5.GetOutClick:integer;
begin
  result:=OutClick;
  OutClick:=0;
end;

//function  TForm5.GetRobotOutClick:integer;
//begin
//  result:=RobotOutClick;
//  RobotOutClick:=0;
//end;

procedure TForm5.btnIoSettingsClick(Sender: TObject);
begin
  fromIoLayout.setMetrixVars(frmMain.getMetrixInVarNames, frmMain.getMetrixOutVarNames);
  fromIoLayout.btnReadFromFileClick(nil);
  fromIoLayout.Visible := True;
end;

procedure TForm5.btrResetNameClick(Sender: TObject);
begin
 formcreate(nil);
end;

procedure TForm5.Button1Click(Sender: TObject);
begin
Form5.Visible:=false;
end;

procedure TForm5.CRelativeClick(Sender: TObject);
begin
  CRelClick:=true;
end;

function  TForm5.GetUjKod:boolean;
begin
  Result:=ujkod;
end;

procedure TForm5.lblMotorCntDblClick(Sender: TObject);
begin
ClearMCnt:=true;
end;

procedure TForm5.MinMaxClick(Sender: TObject);
begin
if form5.Width < 800 then
        begin
           form5.Width:=1010;
           form5.Height:=600;
        end
        else begin
           form5.Width:=655;
           form5.Height:=600;
        end;
end;

procedure TForm5.ResetUjkod;
begin
  ujkod:=false;
  DMC_Send.Enabled:=true;
end;

procedure TForm5.DMCSimulator(Sender: TObject);
begin
DMC_Send.Enabled:=false;
ujkod:=true;
end;

procedure TForm5.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 Robot_Direct_out.Checked:=false;
 Robot_Out_box.Enabled:=false;
end;

function TForm5.readIoLayout():boolean;
var
  i, nr: integer;
  plcInNames, plcOutNames, robotInNames, robotOutNames: array of String;
  keys: TStringList;
  sectionName : String;

begin
  PLCOutputs := '';
  PLCInputs := '';
  RobotInputs := '';
  RobotOutputs := '';
  result := false;

  SetLength(plcInNames,33);
  plcInNames[0] := 'PLC Input Def';
  for i := 1 to Length(plcInNames) - 1 do plcInNames[i] := 'I'+IntToStr(i)+' ';

  SetLength(plcOutNames,17);
  plcOutNames[0] := 'PLC Output Def';
  for i := 1 to Length(plcOutNames) - 1 do plcOutNames[i] := 'O'+IntToStr(i)+' ';

  SetLength(robotInNames,17);  //Megfordíttam a feliratokat mert nekem nem voltlogikus P.I.
  robotInNames[0] := 'Robot Outputs';
  for i := 1 to Length(robotInNames) - 1 do robotInNames[i] := 'I'+IntToStr(i)+' ';

  SetLength(robotOutNames,17); //Megfordíttam a feliratokat mert nekem nem voltlogikus P.I.
  robotOutNames[0] := 'Robot Inputs';
  for i := 01 to Length(robotOutNames) - 1 do robotOutNames[i] := 'O'+IntToStr(i)+' ';

  try
    iniPath := ExtractFilePath(ParamStr(0)) + 'ioLayout.ini';
    iniFile := TIniFile.Create(iniPath);

    //[PLC_Inputs-ertek]---------------------------------------------
    sectionName := 'PLC_Inputs-ertek';
    keys := TStringList.Create();
    iniFile.ReadSection(sectionName,keys);
    for i := 0 to keys.Count - 1 do
      begin
        nr := StrToInt(iniFile.ReadString(sectionName,keys[i],'999'));
        plcInNames[nr] := plcInNames[nr] + keys[i];
      end;

    PLC_Input_Box.Items.Clear;
    for i := 0 to Length(plcInNames) - 1 do PLC_Input_Box.Items.Add(plcInNames[i]);
    PLC_Input_Box.Header[0] := true;

    //[PLC_Outputs-ertek]--------------------------------------
    sectionName := 'PLC_Outputs-ertek';
    keys := TStringList.Create();
    iniFile.ReadSection(sectionName,keys);
    for i := 0 to keys.Count - 1 do
      begin
        nr := StrToInt(iniFile.ReadString(sectionName,keys[i],'999'));
        plcOutNames[nr] := plcOutNames[nr] + keys[i];
      end;

    PLC_Out_Box.Items.Clear;
    PLCO.Cols[0].Clear;
    for i := 0 to Length(plcOutNames) - 1 do
      begin
        PLC_Out_Box.Items.Add(plcOutNames[i]);
        PLCO.Cols[0].Add(plcOutNames[i]);
      end;
    PLC_Out_Box.Header[0] := true;

    //[ROBOT_Inputs-ertek]--------------------------------------
    sectionName := 'ROBOT_Outputs-ertek';
//    sectionName := 'ROBOT_Inputs-ertek';
    keys := TStringList.Create();
    iniFile.ReadSection(sectionName,keys);

    for i := 0 to keys.Count - 1 do
      begin
        nr := StrToInt(iniFile.ReadString(sectionName,keys[i],'999'));
        robotInNames[nr] := robotInNames[nr] + keys[i];
      end;
    Robot_Input_Box.Items.Clear;
    for i := 0 to Length(robotInNames) - 1 do Robot_Input_Box.Items.Add(robotInNames[i]);

    Robot_Input_Box.Header[0] := true;

    //[ROBOT_Outputs-ertek]--------------------------------------
//    sectionName := 'ROBOT_Outputs-ertek';
    sectionName := 'ROBOT_Inputs-ertek';
    keys := TStringList.Create();
    iniFile.ReadSection(sectionName,keys);

    for i := 0 to keys.Count - 1 do
      begin
        nr := StrToInt(iniFile.ReadString(sectionName,keys[i],'999'));
        robotOutNames[nr] := robotOutNames[nr] + keys[i];
      end;

    Robot_Out_Box.Items.Clear;
    for i := 0 to Length(robotOutNames) - 1 do Robot_Out_Box.Items.Add(robotOutNames[i]);
    Robot_Out_Box.Header[0] := true;

    result := true;
  finally
    iniFile.Free();

  end;

  if not result then ShowMessage('IO kiosztás olvasása sikertelen. /Form5/');
end;

procedure TForm5.FormCreate(Sender: TObject);
begin
  readIoLayout();

  PLC_Input_box.Header[0]:=true;
  PLC_Out_box.Header[0]:=true;
  PLCIN_ON.Header[0]:=true;
  PLCIN_OFF.Header[0]:=true;
  PLCOUT_OFF.Header[0]:=true;
  PLCOUT_ON.Header[0]:=true;

 // R2SimBox.Header[0]:=true;
  Robot_Input_box.Header[0]:=true;
  Robot_Out_box.Header[0]:=true;

  RobotIN_ON.Header[0]:=true;
  RobotIN_OFF.Header[0]:=true;
  RobotOUT_ON.Header[0]:=true;
  RobotOUT_OFF.Header[0]:=true;

  AnalogIn.ColWidths[1]:=100;
  AnalogIn.Cells[0,0]:='ANA1';
  AnalogIn.Cells[0,1]:='ANA2';
  AnalogIn.Cells[0,2]:='ANA3';
  AnalogIn.Cells[0,3]:='ANA4';
  AnalogIn.Cells[0,4]:='ANA5';
  AnalogIn.Cells[0,5]:='ANA6';

  MotorST.ColWidths[1]:=100;
  MotorST.Cells[0,0]:='M1 st';
  MotorST.Cells[0,1]:='pos';
  MotorST.Cells[0,2]:='';
  MotorST.Cells[0,3]:='M2 st';
  MotorST.Cells[0,4]:='pos';

  PLCOUT_ON.Header[0]:=true;
  PLCOUT_OFF.Header[0]:=true;

  PLCIN_SON:=0; //OR mask
  PLCIN_SOFF:=$FFFFFFFF; //AND mask

  PLCOUT_SON:=0; //OR mask
  PLCOUT_SOFF:=$FFFFFFFF; //AND mask

  ROBOTIN_SON:=0; //OR mask
  ROBOTIN_SOFF:=$FFFFFFFF; //AND mask

  ROBOTOUT_SON:=0; //OR mask
  ROBOTOUT_SOFF:=$FFFFFFFF; //AND mask

end;


procedure TForm5.PLCODrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect;  State: TGridDrawState);
begin
 with (Sender as TStringGrid) do
   begin
        if (Arow>0)and (Acol>0) then
            begin
                if PLCO.Cells[1,Arow]='1'
                    then Canvas.Brush.Color := clLime
                    else Canvas.Brush.Color := clyellow;
            end else Canvas.Brush.Color := clBtnface;
        Canvas.Pen.Color:=clBlack;
        Canvas.TextRect(Rect, Rect.Left + 2, Rect.Top + 2, PLCO.cells[acol, arow]);
        Canvas.FrameRect(Rect);
   end;
end;




///////////// 23.07.29.


procedure TForm5.PLCIN32(PIN:Uint64);
var
x:integer;
begin
//      if PC1.ActivePage=TWSetup then


        Label13.Caption:='IN: ';
        for x := 1 to 8 do if (PIN and ($1 shl (x-1)))>0   then Label13.Caption:= Label13.Caption+'1'
                                                           else Label13.Caption:= Label13.Caption+'0';
        Label13.Caption:= Label13.Caption+' ';
        for x :=9 to 16 do if  (PIN and ($1 shl (x-1)))>0  then Label13.Caption:= Label13.Caption+'1'
                                                           else Label13.Caption:= Label13.Caption+'0';
        Label13.Caption:= Label13.Caption+' ';
        for x :=17 to 24 do if (PIN and ($1 shl (x-1)))>0  then Label13.Caption:= Label13.Caption+'1'
                                                           else Label13.Caption:= Label13.Caption+'0';


end;

procedure TForm5.PLCOUT16(POUT:Uint64);
var
x:integer;
begin
        Label14.Caption:= 'OUT:';
        for x := 1 to 8 do if ((POUT and ($1 shl (x-1)))>0)  then Label14.Caption:= Label14.Caption+'1'
                                                             else Label14.Caption:= Label14.Caption+'0';
        Label14.Caption:= Label14.Caption+' ';
        for x := 9 to 16 do if ((POUT and ($1 shl (x-1)))>0) then Label14.Caption:= Label14.Caption+'1'
                                                             else Label14.Caption:= Label14.Caption+'0';
end;

//PLC INPUT
procedure TForm5.PLCIN_OFFClick(Sender: TObject);
begin
PLCSetIN_OFF(nil);
PLCSetIN_ON(nil);
end;

procedure TForm5.PLCIN_ONClick(Sender: TObject);
begin
PLCSetIN_ON(nil);
PLCSetIN_OFF(nil);
end;

procedure TForm5.PLCSetIN_OFF(Sender: TObject);
var
i:integer;
Mask:integer;
begin
  if pass then exit;

  try
    Pass:=true;
    PLCIN_SOFF:=0;
    Mask:=1;

    for I := 1 to PLCIN_OFF.Items.Count - 1 do
          begin
           if PLCIN_OFF.Checked[i] then
              begin
                  PLCIN_SOFF:=PLCIN_SOFF or Mask;
                  PLCIN_ON.Checked[i]:=false;  //kikapcs
              end;

            Mask:= (Mask shl 1);
          end;
     PLCIN_SOFF:=PLCIN_SOFF xor $FFFFFFFF;
  finally
    Pass:=false;
  end;

end;

procedure TForm5.PLCSetIN_ON(Sender: TObject);
var
i:integer;
Mask:integer;
begin
  if pass then exit;

  try
    Pass:=true;
    PLCIN_SON:=0;

    Mask:=1;

    for I := 1 to PLCIN_ON.Items.Count - 1 do
          begin
           if PLCIN_ON.Checked[i] then
              begin
                  PLCIN_SON:=PLCIN_SON or Mask;
                  PLCIN_OFF.Checked[i]:=false;  //kikapcs
              end;

            Mask:= (Mask shl 1);
          end;
  finally
    Pass:=false;
  end;

end;





//PLC OUTPUT

procedure TForm5.PLCOUT_OFFClick(Sender: TObject);
begin
PLCSetOUT_OFF(nil);
PLCSetOUT_ON(nil);
end;

procedure TForm5.PLCOUT_ONClick(Sender: TObject);
begin
PLCSetOUT_ON(nil);
PLCSetOUT_OFF(nil);
end;


procedure TForm5.PLCSetOUT_OFF(Sender: TObject);
var
i:integer;
Mask:integer;
begin
  if pass then exit;

  try
    Pass:=true;
    PLCOUT_SOFF:=0;
    Mask:=1;

    for I := 1 to PLCOUT_OFF.Items.Count - 1 do
          begin
           if PLCOUT_OFF.Checked[i] then
              begin
                  PLCOUT_SOFF:=PLCOUT_SOFF or Mask;
                  PLCOUT_ON.Checked[i]:=false;  //kikapcs
              end;

            Mask:= (Mask shl 1);
          end;
     PLCOUT_SOFF:=PLCOUT_SOFF xor $FFFFFFFF;
  finally
    Pass:=false;
  end;

end;

procedure TForm5.PLCSetOUT_ON(Sender: TObject);
var
i:integer;
Mask:integer;
begin
  if pass then exit;

  try
    Pass:=true;
    PLCOUT_SON:=0;

    Mask:=1;

    for I := 1 to PLCOUT_ON.Items.Count - 1 do
          begin
           if PLCOUT_ON.Checked[i] then
              begin
                  PLCOUT_SON:=PLCOUT_SON or Mask;
                  PLCOUT_OFF.Checked[i]:=false;  //kikapcs
              end;

            Mask:= (Mask shl 1);
          end;
  finally
    Pass:=false;
  end;

end;

procedure TForm5.RobotIN_OFFClick(Sender: TObject);
begin
  R2IN_OFF(nil);
  R2IN_ON(nil);

end;

procedure TForm5.RobotIN_ONClick(Sender: TObject);
begin
  R2IN_ON(nil);
  R2IN_OFF(nil);

end;


procedure TForm5.R2IN_ON(Sender: TObject);
var
i:integer;
Mask:integer;
begin
  if pass then exit;

  try
    Pass:=true;
    ROBOTIN_SON:=0;
    Mask:=1;
    for I := 1 to RobotIN_ON.Items.Count - 1 do
          begin
           if RobotIN_ON.Checked[i] then
              begin
                  ROBOTIN_SON:=ROBOTIN_SON or Mask;
                  RobotIN_OFF.Checked[i]:=false;  //kikapcs
              end;
            Mask:= (Mask shl 1);
          end;
  finally
    Pass:=false;
  end;
end;

procedure TForm5.R2IN_OFF(Sender: TObject);
var
i:integer;
Mask:integer;
begin
  if pass then exit;

  try
    Pass:=true;
    ROBOTIN_SOFF:=0;
    Mask:=1;
    for I := 1 to RobotIN_OFF.Items.Count - 1 do
          begin
           if RobotIN_OFF.Checked[i] then
              begin
                  ROBOTIN_SOFF:=ROBOTIN_SOFF or Mask;
                  RobotIN_ON.Checked[i]:=false;  //kikapcs
              end;
            Mask:= (Mask shl 1);
          end;
    ROBOTIN_SOFF:=ROBOTIN_SOFF xor $FFFFFFFF;
  finally
    Pass:=false;
  end;
end;

procedure TForm5.RobotOUT_OFFClick(Sender: TObject);
begin
 R2OUT_OFF(nil);
 R2OUT_ON(nil);

end;

procedure TForm5.RobotOUT_ONClick(Sender: TObject);
begin
  R2OUT_ON(nil);
  R2OUT_OFF(nil);

end;

procedure TForm5.R2OUT_ON(Sender: TObject);
var
i:integer;
Mask:integer;
begin
  if pass then exit;

  try
    Pass:=true;
    ROBOTOUT_SON:=0;
    Mask:=1;
    for I := 1 to RobotOUT_ON.Items.Count - 1 do
          begin
           if RobotOUT_ON.Checked[i] then
              begin
                  ROBOTOUT_SON:=ROBOTOUT_SON or Mask;
                  RobotOUT_OFF.Checked[i]:=false;  //kikapcs
              end;
            Mask:= (Mask shl 1);
          end;
  finally
    Pass:=false;
  end;


end;

procedure TForm5.R2OUT_OFF(Sender: TObject);
var
i:integer;
Mask:integer;
begin
  if pass then exit;

  try
    Pass:=true;
    ROBOTOUT_SOFF:=0;
    Mask:=1;
    for I := 1 to RobotOUT_OFF.Items.Count - 1 do
          begin
           if RobotOUT_OFF.Checked[i] then
              begin
                  ROBOTOUT_SOFF:=ROBOTOUT_SOFF or Mask;
                  RobotOUT_ON.Checked[i]:=false;  //kikapcs
              end;
            Mask:= (Mask shl 1);
          end;
    ROBOTOUT_SOFF:=ROBOTOUT_SOFF xor $FFFFFFFF;
  finally
    Pass:=false;
  end;
end;

//////////////////////////////////////////////////////

procedure TForm5.PLC_Direct_InputClick(Sender: TObject);
begin
  PLCIN_ON.Enabled := PLC_Direct_Input.Checked;
  PLCIN_OFF.Enabled:= PLC_Direct_Input.Checked;
end;

procedure TForm5.PLC_Direct_OutClick(Sender: TObject);
begin
  PLCOUT_ON.Enabled := PLC_Direct_Out.Checked;
  PLCOUT_OFF.Enabled:= PLC_Direct_Out.Checked;
end;


procedure TForm5.Robot_Direct_InputClick(Sender: TObject);
begin
  RobotIN_ON.Enabled:= Robot_Direct_Input.Checked;
  RobotIN_OFF.Enabled:= Robot_Direct_Input.Checked;
end;

procedure TForm5.Robot_Direct_outClick(Sender: TObject);
begin
  RobotOUT_ON.Enabled := Robot_Direct_Out.Checked;
  RobotOUT_OFF.Enabled:= Robot_Direct_Out.Checked;
end;

end.
