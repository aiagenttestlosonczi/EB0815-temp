unit UnitIoSettings;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, ExtCtrls, AdvPageControl, ComCtrls, IniFiles;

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
    strngrd1: TStringGrid;
    pnlDevPort: TPanel;
    Label1: TLabel;
    listDevPorts: TListBox;
    btnInfo: TButton;
    btnDeAssign: TButton;
    lbllblSatus: TLabel;
    btnWriteFile: TButton;
    btnReadFromFile: TButton;
    lblHdr: TLabel;
    Button1: TButton;
    memoVarInfo: TMemo;
    memoPortInfo: TMemo;
    cbPortGroups: TComboBox;
    lbl3: TLabel;
    Panel1: TPanel;

    procedure FormCreate(Sender: TObject);
    procedure cbPortGroupsChange(Sender: TObject);

  private
    { Private declarations }
    iniFile : TIniFile;


  public
    { Public declarations }
    procedure setPortGroups();
    procedure setNrOfPortsOnPlc (s : String; count : integer);
    procedure setPlcVariableNames (s : string; varNames : array of string);
  end;

var
  fromIoLayout: TfromIoLayout;
  portGroups : Array[0..1] of String;
  plcInVariables : array of String;
  plcOutVariables : array of String;
  plcInPorts : array of Integer;
  plcOutPorts : array of Integer;


implementation
{$R *.dfm}

procedure TfromIoLayout.setPlcVariableNames(s: string; varNames: array of string);
var
  i, len: integer;
begin
  len := Length(varNames);
  if s = 'IN' then
      begin
        SetLength(plcInVariables, len);
        for i := 0 to len - 1 do plcInVariables[i] := varNames[i];
      end
  else if s = 'OUT' then
      begin
        SetLength(plcOutVariables, len);
        for i := 0 to len - 1 do plcOutVariables[i] := varNames[i];
      end;
end;

procedure TfromIoLayout.setNrOfPortsOnPlc(s: string; count: Integer);
var
  i : integer;
begin
  if s = 'IN' then
    begin
       SetLength(plcInPorts, count);
       for i := 0 to count - 1 do  plcInPorts[i] := i;
    end
  else if s = 'OUT' then
    begin
        SetLength(plcOutPorts, count);
        for i := 0 to count - 1 do  plcOutPorts[i] := i;
      end;

end;


procedure TfromIoLayout.cbPortGroupsChange(Sender: TObject);
var
  i: integer;
  selected : String;
begin
  selected := cbPortGroups.Text;

  if selected = 'PLC INPUTS' then
    begin
      listPlcVariables.Items.Clear;
      listDevPorts.Items.Clear;
      for i := 0 to Length(plcInVariables)-1 do listPlcVariables.Items.Add(plcInVariables[i]);
      for i := 0 to Length(plcInPorts)-1 do listDevPorts.Items.Add(IntToStr(plcInPorts[i]));
    end
  else if selected =  'PLC OUTPUTS' then
    begin
      listPlcVariables.Items.Clear;
      listDevPorts.Items.Clear;
      for i := 0 to Length(plcOutVariables)-1 do listPlcVariables.Items.Add(plcOutVariables[i]);
      for i := 0 to Length(plcOutPorts)-1 do listDevPorts.Items.Add(IntToStr(plcOutPorts[i]));
    end;

end;


procedure TfromIoLayout.FormCreate(Sender: TObject);
begin
  setPortGroups();

  //if FileExists('VTM.ini') then ShowMessage('igen');

  //iniFile := TInifile.Create('VTM.ini');
end;

procedure TfromIoLayout.setPortGroups;
var
  i:integer;
begin
  portGroups[0] := 'PLC INPUTS';
  portGroups[1] := 'PLC OUTPUTS';
  for i := 0 to Length(portGroups) - 1 do  cbPortGroups.Items.Add(portGroups[i]);
end;

end.
