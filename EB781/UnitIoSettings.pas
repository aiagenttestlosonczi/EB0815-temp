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
    tmrUIControl: TTimer;

    procedure FormCreate(Sender: TObject);
    procedure cbPortGroupsChange(Sender: TObject);
    procedure memoVarInfoDblClick(Sender: TObject);
    procedure btnInfoChangeClick(Sender: TObject);
    procedure setGrid();
    procedure addToGrid;
    procedure btnAssignClick(Sender: TObject);
    procedure presetPlc();
    procedure presetUi();
    procedure setAsUsage(group: string; portName: String; metrixVariableName : String; used: Boolean);
    procedure btnDeAssignClick(Sender: TObject);
    procedure removeFromGrid();
    procedure tmrUIControlTimer(Sender: TObject);
    procedure infoEditOff();
    procedure updateInfoMemo(Sender : TObject);
    function getComment(groupName : String; listName: String; itemName : String) : TStrings;
    procedure setComment(groupName : String; listName: String; itemName : String; commentText : String);
    //procedure readLayoutFromFile();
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

procedure TFromIoLayout.setComment(groupName : String; listName: String; itemName : String; commentText : String);

begin
   //ljgh
end;


function TfromIoLayout.getComment(groupName : String; listName: String; itemName : String) : TStrings;
var
  i:integer;
  portsToCheck: packOfPorts;
  varsToCheck: packOfVariables;

begin
  if (groupName = PLC_INPORTS_NAME) and (listName = 'listDevPorts') then
      for i := 0 to Plc.inPorts.nrOfports - 1 do
        if Plc.inPorts.ports[i].number = StrToInt(itemName) then  result = Plc.inPorts.ports[i].comment

  else if (groupName = PLC_INPORTS_NAME) and (listName = 'listPlcVariables') then
      for i := 0 to Length(sysVars.inVars) do
        if sysVars.inVars[i].name = itemName then  result = sysVars.inVars[i].comment

  else if (groupName = PLC_OUTPORTS_NAME) and (listName = 'listDevPorts') then
      for i := 0 to Plc.outPorts.nrOfports - 1 do
        if Plc.outPorts.ports[i].number = StrToInt(itemName) then  result = Plc.outPorts.ports[i].comment

  else if (groupName = PLC_OUTPORTS_NAME) and (listName = 'listPlcVariables') then
      for i := 0 to Length(sysVars.outVars) do
        if sysVars.outVars[i].name = itemName then  result = sysVars.outVars[i].comment;
end;



procedure TfromIoLayout.updateInfoMemo(Sender: TObject);
var
  senderName, groupName : string;
  senderObj : TListBox;
  memoToChange : TMemo;
  i : integer;
begin

  try
     senderObj := Sender as TListbox;
     if senderObj.ItemIndex < 0 then exit;
     senderName := senderObj.Name;
     groupName := cbPortGroups.Text;

     if senderName = 'listDevPorts' then memoToChange := memoPortInfo
      else if senderName = 'listPlcVariables' then  memoToChange := memoVarInfo;

     memoToChange.Lines := getComment(groupName, senderName, senderObj.Items[senderObj.ItemIndex]);



  except
    on E: Exception do
      ShowMessage('Hiba történt: ' + E.Message);
  end;


end;

procedure TfromIoLayout.removeFromGrid();
var
  values : TStringArray;
  i, selectedRow : integer;
  emptyArray : array[0..4] of String;
begin
  selectedRow := strGrid.Row;
  values := tableHandler.getDataFromSelectedRow(strGrid);
  case strGrid.RowCount of
    1:  exit;
    2:  begin
          for i := 0 to Length(emptyArray) - 1 do emptyArray[i] := '';
          tableHandler.updateRow(strGrid,selectedRow,emptyArray);
        end;

    else  tableHandler.deleteSelectedRow(strGrid, selectedRow);
  end;

  setAsUsage(values[4],values[0], values[2], false);
  cbPortGroupsChange(nil);
end;

procedure TfromIoLayout.setAsUsage(group: string; portName: String; metrixVariableName : String; used: boolean);
var
  i:integer;
  portsToCheck: packOfPorts;
  varsToCheck: packOfVariables;

begin
  if group = PLC_INPORTS_NAME then
    begin
      portsToCheck := plc.inPorts;
      varsToCheck := sysVars.inVars;
    end
  else if group = PLC_OUTPORTS_NAME then
       begin
         portsToCheck := plc.outPorts;
         varsToCheck := sysVars.outVars;
       end;


  for i := 0 to portsToCheck.nrOfports - 1 do
        if portsToCheck.ports[i].number = StrToInt(portName) then portsToCheck.ports[i].isUsed := used;

  for i := 0 to Length(varsToCheck)-1 do
    begin
       if varsToCheck[i].name = metrixVariableName then varsToCheck[i].used := used;
    end;



end;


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

procedure TfromIoLayout.tmrUIControlTimer(Sender: TObject);
begin
  if  (listDevPorts.ItemIndex<0) or (listPlcVariables.ItemIndex<0) then
    btnAssign.Enabled := false
  else
    btnAssign.Enabled := true;

  if strGrid.Row<1 then btnDeAssign.Enabled := false
  else btnDeAssign.Enabled:= true;

  if  (listDevPorts.ItemIndex<0) and (listPlcVariables.ItemIndex<0) then
    btnInfoChange.Enabled := false
  else
    btnInfoChange.Enabled := true;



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
  data : array [0..4] of String;


begin
  data [0] := listDevPorts.items[listDevPorts.ItemIndex];
  data [1] := memoPortInfo.Lines.ToString;
  data [2] := listPlcVariables.items[listPlcVariables.ItemIndex];
  data [3] := memoVarInfo.Lines.ToString;
  data [4] := cbPortGroups.Text;


  lastRow := strGrid.RowCount-1;
  isLastRowEmpty := true;
  for i := 0 to 4 do
    begin
      if (Length(strGrid.Cells[i,lastRow])>0) and isLastRowEmpty then isLastRowEmpty := false;
    end;


  if not isLastRowEmpty then
  begin
    tableHandler.addRowAfter(strGrid, lastRow);
    lastRow := strGrid.RowCount-1;
  end;
  //------------

  tableHandler.updateRow(strGrid,lastRow,data);

  setAsUsage(cbPortGroups.Text, data[0], data[2], true);

  cbPortGroupsChange(nil);



end;


procedure TfromIoLayout.setGrid();
var
  header : array[0..4] of String;
begin
  header[0] := 'PLC Port';
  header[1] := 'Port komment';
  header[2] := 'Metrix változó';
  header[3] := 'Változó komment';
  header[4] := 'Csoport';

  tableHandler.setHeader(strGrid, header);
end;


procedure TfromIoLayout.btnAssignClick(Sender: TObject);
begin
   addToGrid();
   infoEditOff;
end;

procedure TfromIoLayout.btnDeAssignClick(Sender: TObject);
begin
  removeFromGrid();
  infoEditOff;
end;

procedure TfromIoLayout.infoEditOff();
begin
  btnInfoChange.Down := false;
  btnInfoChangeClick(btnInfoChange);
end;

procedure TfromIoLayout.btnInfoChangeClick(Sender: TObject);
var
  i : integer;
  memos : Array[0..1] of TMemo;
  lists : Array[0..1] of TListBox;
  senderObj : TSpeedButton;
  isActive : boolean;

begin
  senderObj:= Sender as TSpeedButton;
  isActive := senderObj.Down;
  memos[0] := memoVarInfo;
  memos[1] := memoPortInfo;
  lists[0] := listPlcVariables;
  lists[1] := listDevPorts;

  btnAssign.Enabled := not isActive;

  for i := 0 to 1 do
    begin
      if lists[i].ItemIndex>0 then
          begin
            memos[i].ReadOnly := not isActive;
            if isActive then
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
    end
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
