unit UnitIoSettings;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, ExtCtrls, AdvPageControl, ComCtrls, IniFiles,
  Buttons, tableHandler, JvExGrids, JvStringGrid, CommonTypes;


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
    procedure setUsageAs(group: string; portName: String; listName : String; used: Boolean);
    procedure btnDeAssignClick(Sender: TObject);
    procedure removeFromGrid();
    procedure tmrUIControlTimer(Sender: TObject);
    procedure infoEditOff();
    procedure updateInfoMemo(Sender : TObject);
    function getComment(groupName : String; listName: String; itemName : String) : TStrings;
    procedure setComment(port: singlePort; memo : TMemo);
    function selectPorts(groupName : String; listName: String) : packOfPorts;
    function getPort(groupName, listName, portName: String) : singlePort;
    procedure listPlcVariablesClick(Sender: TObject);
    procedure loadComment(port: singlePort; memo : TMemo);
    procedure listDevPortsClick(Sender: TObject);
    procedure btnWriteFileClick(Sender: TObject);
    procedure btnReadFromFileClick(Sender: TObject);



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
  sysVars : device;
  iniPath : string;


const
  PLC_INPUT_COUNT : Integer = 24;
  PLC_OUTPUT_COUNT : Integer = 24;
  PLC_INPORTS_NAME : string = 'PLC_Inputs';
  PLC_OUTPORTS_NAME : string = 'PLC_Outputs';


implementation
{$R *.dfm}

procedure TfromIoLayout.loadComment(port: singlePort; memo : TMemo);
var
  i : integer;
  emptyStrings : TStrings;
begin
  memo.Lines.Clear;
  if port.comment = nil then
    begin
//      port.comment := TStringList.Create;
//      port.comment.Add('');
    end
  else
    begin
      for i := 0 to port.comment.Count - 1 do memo.Lines.Add(port.comment[i]);
    end;

end;

function TfromIoLayout.selectPorts(groupName : String; listName: String) : packOfPorts;
var
  portsToCheck: packOfPorts;
  dev : device;

begin
  if listName = 'listPlcVariables' then  dev := sysVars
    else if listName = 'listDevPorts' then dev := plc;

  if groupName = PLC_INPORTS_NAME then  portsToCheck := dev.inPorts
    else if groupName = PLC_OUTPORTS_NAME then portsToCheck := dev.outPorts;

  Result := portsToCheck;
end;

function TfromIoLayout.getPort(groupName, listName, portName: String) : singlePort;
var
  i : integer;
  portsToCheck : packOfPorts;
begin
  portsToCheck := selectPorts(groupName,listName);
  for i := 0 to portsToCheck.nrOfports - 1 do
    begin
      if portsToCheck.ports[i].name = portName then

        begin
          Result := portsToCheck.ports[i];

          break;
        end;
    end;
end;


procedure TFromIoLayout.setComment(port: singlePort; memo : TMemo);
var
  i: integer;
  emptyStrings : TStrings;
begin


  if port.comment<>nil then
//   if false then
    begin

      for i := 0 to memo.Lines.Count - 1 do port.comment.Add(memo.Lines[i]);
    end
  else
    begin
       ShowMessage('itt');
      emptyStrings := TStringList.Create;
      ShowMessage('ott');
//      port.comment := emptyStrings;
    end;

end;


function TfromIoLayout.getComment(groupName : String; listName: String; itemName : String) : TStrings;
var
  i:integer;
  portsToCheck: packOfPorts;
  port : singlePort;
  comment : TStrings;
  emptyStrings : TStrings;

begin
  portsToCheck := selectPorts(groupName, listName);

  for i := 0 to Length(portsToCheck.ports) - 1 do
    begin


      if portsToCheck.ports[i].name = itemName then
        begin
          comment := portstocheck.ports[i].comment;

          if comment <> nil then Result := portsToCheck.ports[i].comment
            else
              begin
                emptyStrings := TStringList.Create;
                emptyStrings.Add('');
                Result:=emptyStrings;
              end;
          exit;
        end;
    end;


end;



procedure TfromIoLayout.updateInfoMemo(Sender: TObject);
var
  senderName, groupName : string;
  senderObj : TListBox;
  memoToChange : TMemo;
  i : integer;
begin
//
//  try
//     senderObj := Sender as TListbox;
//     if senderObj.ItemIndex < 0 then exit;
//     senderName := senderObj.Name;
//     groupName := cbPortGroups.Text;
//
//     if senderName = 'listDevPorts' then memoToChange := memoPortInfo
//      else if senderName = 'listPlcVariables' then  memoToChange := memoVarInfo;
//
//     memoToChange.Lines := getComment(groupName, senderName, senderObj.Items[senderObj.ItemIndex]);
//
//
//
//  except
//    on E: Exception do
//      ShowMessage('Hiba történt: ' + E.Message);
//  end;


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

  setUsageAs(values[4],values[0], 'listDevPorts', false);
  setUsageAs(values[4],values[2], 'listPlcVariables', false);
  cbPortGroupsChange(nil);
end;

procedure TfromIoLayout.setUsageAs(group: string; portName: String; listName : String; used: boolean);
var
  i:integer;
  dev : device;
  portsToCheck: packOfPorts;

begin
  portsToCheck:= selectPorts(group, listName);
  for i := 0 to portsToCheck.nrOfports - 1 do
        if portsToCheck.ports[i].name = portName then portsToCheck.ports[i].isUsed := used;

end;


procedure TfromIoLayout.setMetrixVars(arrIn : TStringArray; arrOut : TStringArray);
var
  i : integer;
  emptyComment : TStrings;
begin
  emptyComment := TStrings.Create;
  SetLength(sysVars.inPorts.ports, Length(arrIn));

  sysVars.inPorts.nrOfports := Length(arrIn);
  for i := 0 to Length(arrIn) - 1 do
    begin
        sysVars.inPorts.ports[i].name := arrIn[i];
        sysVars.inPorts.ports[i].comment := TStringList.Create;
        sysVars.inPorts.ports[i].isUsed := false;
    end;

    sysVars.outPorts.nrOfports := Length(arrOut);
  SetLength(sysVars.outPorts.ports ,Length(arrOut));
  for i := 0 to Length(arrOut) - 1 do
    begin
        sysVars.outPorts.ports[i].name := arrOut[i];
        sysVars.outPorts.ports[i].comment := TStringList.Create;
        sysVars.outPorts.ports[i].isUsed := false;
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

  if listDevPorts.ItemIndex<0 then memoPortInfo.Lines.Clear;
  if listPlcVariables.ItemIndex<0 then memoVarInfo.Lines.Clear;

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
      Plc.inPorts.ports[i].name := IntToStr(i+1);
      Plc.inPorts.ports[i].comment := TStringList.Create;
      Plc.inPorts.ports[i].isUsed := false;
    end;

   Plc.outPorts.nrOfports := PLC_OUTPUT_COUNT;
   SetLength(Plc.outPorts.ports,PLC_OUTPUT_COUNT);
   for i := 0 to PLC_OUTPUT_COUNT-1 do
     begin
      Plc.outPorts.ports[i].name := IntToStr(i+1);
      Plc.outPorts.ports[i].comment := TStringList.Create;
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
  data [1] := memoPortInfo.text;
  data [2] := listPlcVariables.items[listPlcVariables.ItemIndex];
  data [3] := memoVarInfo.text;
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

  tableHandler.updateRow(strGrid,lastRow,data);

  setUsageAs(cbPortGroups.Text, data[0], 'listDevPorts', true);
  setUsageAs(cbPortGroups.Text, data[2], 'listPlcVariables', true);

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
   btnWriteFile.Enabled := true;
end;

procedure TfromIoLayout.btnDeAssignClick(Sender: TObject);
begin
  removeFromGrid();
  infoEditOff;
  btnWriteFile.Enabled := true;
end;

procedure TfromIoLayout.infoEditOff();
begin
  btnInfoChange.Down := false;
  btnInfoChangeClick(btnInfoChange);
end;



procedure TfromIoLayout.listDevPortsClick(Sender: TObject);
var
  port : singlePort;
begin
//  memoVarInfo.Lines := getComment(cbPortGroups.Text,'listPlcVariables',listPlcVariables.Items[listPlcVariables.ItemIndex]);

  port := getPort(cbPortGroups.Text, 'listDevPorts', listDevPorts.Items[listDevPorts.ItemIndex]);

  loadComment(port, memoPortInfo);
end;


procedure TfromIoLayout.listPlcVariablesClick(Sender: TObject);
var
  port : singlePort;
begin
  port := getPort(cbPortGroups.Text, 'listPlcVariables', listPlcVariables.Items[listPlcVariables.ItemIndex]);
  loadComment(port, memoVarInfo);
end;

procedure TfromIoLayout.btnInfoChangeClick(Sender: TObject);
var
  i : integer;
  memos : Array[0..1] of TMemo;
  lists : Array[0..1] of TListBox;
  senderObj : TSpeedButton;
  isActive : boolean;
  portName, listName : String;
  port : singlePort;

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
      if lists[i].ItemIndex>=0 then
          begin
            memos[i].ReadOnly := not isActive;
            portName := lists[i].Items[lists[i].ItemIndex];
            listName := lists[i].Name;
            port := getPort(cbPortGroups.Text,listName,portName);
            if isActive then
                begin
                   memos[i].Color := clInfoBk;
                   memos[i].BorderStyle := bsSingle;
                end
              else
                begin
                  memos[i].Color := clMenu;
                  memos[i].BorderStyle := bsNone;
                  setComment(port, memos[i]);
                end;
          end;
    end ;

    if isActive then
        begin
          btnInfoChange.Caption := 'Info mentés';
          listDevPorts.Enabled := false;
          listPlcVariables.Enabled := false;
        end
      else
        begin
          listDevPorts.Enabled := true;
          listPlcVariables.Enabled := true;
          btnInfoChange.Caption := 'Infó módosítás';
        end;



end;

procedure TfromIoLayout.btnReadFromFileClick(Sender: TObject);
var
  i,j,k : integer;
  varNames, sections, keys, groups, SL : TStringList;
  portNr, portCom, varName, varCom, group : String;

begin
  //sdfydf
  if not FileExists(iniPath) then
    begin
      ShowMessage('Nincs betölthetõ fájl.');
      btnReadFromFile.Enabled := false;
      Exit;
    end;

    sections := TStringList.Create;
    groups := TStringList.Create;
    iniFile.ReadSections(sections);
    for i := 0 to sections.Count - 1 do
      begin
        iniFile.ReadSection(sections,varNames);
        SL.Delimiter := '-';
        SL.StrictDelimiter := True;
        SL.DelimitedText := sections[i];
        group :=SL[0];

        for j := 0 to sections.Count - 1 do
        begin
          varName:= varNames[j];
          varCom:=  iniFile.ReadString('[PLC_Inputs-metrixKomment]',varName,'na');
          portNr := iniFile.ReadString('[PLC_Inputs-ertek]',varName,'999');
          portCom:=  iniFile.ReadString('[PLC_Inputs-portKomment]',portNr,'na');


          //ide kell: értékek gridbe + olvasott adatok mentése
        end;
      end;


    {
[PLC_Inputs-ertek]
I_CsucsNYITVA=2
I_TempHatul=6
I_darabUlek=8
[PLC_Inputs-portKomment]
2=
6=
8=
[PLC_Inputs-metrixKomment]
I_CsucsNYITVA=
I_TempHatul=
I_darabUlek=
[-ertek]
=
[-portKomment]
=
[-metrixKomment]
=
    }

//  sections := TStringList.Create;
//  IniFile.ReadSections(sections);
//  for i:=0 to sections.Count-1 do
//    begin
//      keys := TStringList.Create;
//      iniFile.ReadSection(sections[i],keys);
//
//    end;

end;
procedure TfromIoLayout.btnWriteFileClick(Sender: TObject);
var
  i : integer;
  portNr, portCom, varName, varCom, group : String;

begin
  DeleteFile(iniPath);
  iniFile := TIniFile.Create(iniPath);
  for i := 1 to strGrid.RowCount do
    begin
      portNr := strGrid.Cells[0,i];
      portCom := strGrid.Cells[1,i];
      varName := strGrid.Cells[2,i];
      varCom := strGrid.Cells[3,i];
      group := strGrid.Cells[4,i];

      iniFile.WriteString(group+'-ertek',varName,portNr);
      iniFile.WriteString(group+'-portKomment',portNr,portCom);
      iniFile.WriteString(group+'-metrixKomment',varName,varCom);

    end;

    ShowMessage('Adatmentés kész.'+ #13#13 + iniPath);
    btnWriteFile.Enabled := false;
end;

procedure TfromIoLayout.cbPortGroupsChange(Sender: TObject);
var
  i: integer;
  selected : String;
  portsToList : packOfPorts;
  varsToList : packOfPorts;
begin
  selected := cbPortGroups.Text;

  if selected = PLC_INPORTS_NAME then
    begin
      portsToList := plc.inPorts;
      varsToList := sysVars.inPorts;
    end
  else if selected = PLC_OUTPORTS_NAME then
    begin
      portsToList := plc.outPorts;
      varsToList := sysVars.outPorts;
    end;

  listDevPorts.Items.Clear();
  listPlcVariables.Items.Clear();

  for i := 0 to portsToList.nrOfports-1 do
    if not portsToList.ports[i].isUsed then listDevPorts.Items.Add(portsToList.ports[i].name);

  for i := 0 to Length(varsToList.ports) - 1 do
    if not varsToList.ports[i].isUsed then listPlcVariables.Items.Add(varsTolist.ports[i].name);

end;


procedure TfromIoLayout.FormCreate(Sender: TObject);
begin
  iniPath := ExtractFilePath(ParamStr(0)) + 'ioLayout.ini';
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
