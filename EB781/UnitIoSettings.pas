unit UnitIoSettings;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, ExtCtrls, AdvPageControl, ComCtrls, IniFiles,
  Buttons, tableHandler, JvExGrids, JvStringGrid, CommonTypes;



//type
//  TStringArray = array of string;

type
  TfromIoLayout = class(TForm)
    pnlHdr: TPanel;
    pnlLeft: TPanel;
    pnlRight: TPanel;
    pnlBtns: TPanel;
    pnlStatus: TPanel;
    lbl1: TLabel;
    listPlcVariables: TListBox;
    lbl2: TLabel;
    pnlDevPort: TPanel;
    Label1: TLabel;
    listDevPorts: TListBox;
    btnAssign: TButton;
    lbllblSatus: TLabel;
    btnWriteFile: TButton;
    btnReadFromFile: TButton;
    lblHdr: TLabel;
    btnDeAssign: TButton;
    memoVarInfo: TMemo;
    memoPortInfo: TMemo;
    cbPortGroups: TComboBox;
    lbl3: TLabel;
    Panel1: TPanel;
    btnInfoChange: TSpeedButton;
    strGrid: TJvStringGrid;

    procedure FormCreate(Sender: TObject);
    procedure cbPortGroupsChange(Sender: TObject);
    procedure memoVarInfoDblClick(Sender: TObject);
    procedure btnInfoChangeClick(Sender: TObject);
    procedure setGrid();
    procedure addToGrid;
    procedure btnAssignClick(Sender: TObject);
    procedure presetPlc();
    procedure presetUi();


    //procedure loadIniFile;

  private
    { Private declarations }
    iniFile : TIniFile;


  public
    { Public declarations }
    procedure setMetrixVars(arrIn : TStringArray; arrOut : TStringArray);
  end;

var
  fromIoLayout: TfromIoLayout;
  Plc : device;
  sysVars : metrixVars;


const
  PLC_INPUT_COUNT : Integer = 24;
  PLC_OUTPUT_COUNT : Integer = 24;
  PLC_INPORTS_NAME : string = 'PLC_Inputs';
  PLC_OUTPORTS_NAME : string = 'PLC_Outputs';

implementation
{$R *.dfm}

procedure TfromIoLayout.setMetrixVars(arrIn : TStringArray; arrOut : TStringArray);
var
  i : integer;
begin

  SetLength(sysVars.inVars, Length(arrIn));
  for i := 0 to Length(arrIn) - 1 do
    begin
        sysVars.InVars[i].name := arrIn[i];
        sysVars.InVars[i].comment := 'n.a.';
        sysVars.InVars[i].used := false;
    end;

  SetLength(sysVars.outVars ,Length(arrOut));
  for i := 0 to Length(arrOut) - 1 do
    begin
        sysVars.OutVars[i].name := arrOut[i];
        sysVars.OutVars[i].comment := 'n.a.';
        sysVars.OutVars[i].used := false;
    end;

end;

procedure TfromIoLayout.presetUi;
begin
  cbPortGroups.Items.Add(Plc.inPorts.name);
  cbPortGroups.Items.Add(Plc.outPorts.name);
end;

procedure TfromIoLayout.presetPlc;
var
  i : integer;
begin
   plc.name := 'PLC';
   plc.inPorts.name := PLC_INPORTS_NAME;
   plc.outPorts.name := PLC_OUTPORTS_NAME;

   Plc.inPorts.nrOfports := PLC_INPUT_COUNT;
   SetLength(Plc.inPorts.ports,PLC_INPUT_COUNT);
   for i := 0 to PLC_INPUT_COUNT-1 do
    begin
      Plc.inPorts.ports[i].number := i+1;
      Plc.inPorts.ports[i].isUsed := false;
    end;

   Plc.outPorts.nrOfports := PLC_OUTPUT_COUNT;
   SetLength(Plc.outPorts.ports,PLC_OUTPUT_COUNT);
   for i := 0 to PLC_OUTPUT_COUNT-1 do
     begin
      Plc.outPorts.ports[i].number := i+1;
      Plc.outPorts.ports[i].isUsed := false;
     end;

end;

procedure TfromIoLayout.addToGrid;
var
  i, lastRow : integer;
  isLastRowEmpty : boolean;
  data : array [0..3] of String;


begin
  data [0] := listDevPorts.items[listDevPorts.ItemIndex];
  data [1] := memoPortInfo.Lines.ToString;
  data [2] := listPlcVariables.items[listPlcVariables.ItemIndex];
  data [3] := memoVarInfo.Lines.ToString;


  lastRow := strGrid.RowCount-1;
  isLastRowEmpty := true;
  for i := 0 to 3 do
    begin
      if (Length(strGrid.Cells[i,lastRow])>0) and isLastRowEmpty then isLastRowEmpty := false;
      if (Length(strGrid.Cells[i,lastRow])>0) and isLastRowEmpty then isLastRowEmpty := false;
      if (Length(strGrid.Cells[i,lastRow])>0) and isLastRowEmpty then isLastRowEmpty := false;
      if (Length(strGrid.Cells[i,lastRow])>0) and isLastRowEmpty then isLastRowEmpty := false;
    end;
  if not isLastRowEmpty then tableHandler.addRowAfter(strGrid, lastRow);

  tableHandler.updateRow(strGrid,lastRow,data);




end;


procedure TfromIoLayout.setGrid();
var
  header : array[0..3] of String;
begin
  header[0] := 'PLC Port';
  header[1] := 'Port komment';
  header[2] := 'Metrix változó';
  header[3] := 'Változó komment';

  tableHandler.setHeader(strGrid, header);
end;


procedure TfromIoLayout.btnAssignClick(Sender: TObject);
begin
   addToGrid();
end;

procedure TfromIoLayout.btnInfoChangeClick(Sender: TObject);
var
  i : integer;
  memos : Array[0..1] of TMemo;
  senderObj : TSpeedButton;

begin
  senderObj:= Sender as TSpeedButton;

  memos[0] := memoVarInfo;
  memos[1] := memoPortInfo;

  for  i:= 0 to Length(memos) - 1 do
  begin
    memos[i].ReadOnly :=  not senderObj.Down;
    if senderObj.Down then
      begin
         memos[i].Color := clInfoBk;
         memos[i].BorderStyle := bsSingle;
      end
    else
      begin
        memos[i].Color := clMenu;
        memos[i].BorderStyle := bsNone;
      end;
  end;
end;

procedure TfromIoLayout.cbPortGroupsChange(Sender: TObject);
var
  i: integer;
  selected : String;
  portsToList : packOfPorts;
  varsToList : packOfVariables;
begin
  selected := cbPortGroups.Text;

  if selected = PLC_INPORTS_NAME then
    begin
      portsToList := plc.inPorts;
      varsToList := sysVars.inVars;
    end
  else if selected = PLC_OUTPORTS_NAME then
    begin
      portsToList := plc.outPorts;
      varsToList := sysVars.OutVars;
    end;

  listDevPorts.Items.Clear();
  listPlcVariables.Items.Clear();

  for i := 0 to portsToList.nrOfports-1 do
    if not portsToList.ports[i].isUsed then listDevPorts.Items.Add(IntToStr(portsToList.ports[i].number));

  for i := 0 to Length(varsToList) - 1 do
    if not varsToList[i].used then listPlcVariables.Items.Add(varsTolist[i].name);

end;


procedure TfromIoLayout.FormCreate(Sender: TObject);
begin

  //setPortGroups();
  setGrid();
  presetPlc();
  presetUI();
  //loadIniFile();


  //if FileExists('VTM.ini') then ShowMessage('igen');

  //iniFile := TInifile.Create('VTM.ini');
end;

procedure TfromIoLayout.memoVarInfoDblClick(Sender: TObject);
var
  obj : TControl;
begin
  obj := sender as TControl;
  obj.Enabled := not obj.Enabled;
  memoVarInfo.Enabled := true;
end;


end.
