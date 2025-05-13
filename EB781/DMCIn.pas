unit DMCIn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls,strutils;

type
  TDMCForm = class(TForm)
    Edit1: TEdit;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure RefEdit;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCForm: TDMCForm;
  wt:integer;
implementation

{$R *.dfm}

procedure TDMCForm.RefEdit;
var
s:string;
c,d:integer;
begin

 s:='P------/------------';
 c:=1;d:=2;
 for c:= 1 to length(edit1.Text) do
        begin
        if d=8 then inc(d);
        s[d]:=edit1.Text[c];
        inc(d);
        end;
  Label1.Caption:=s;
  Button1.Enabled:=(RightStr(s,1)<>'-');

end;


procedure TDMCForm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
x:integer;
begin
    RefEdit;
    if (GetTickCount<wt) then exit;
    if (Button1.Enabled)and(key=13) then button1.Click;
    if key=27 then button2.Click;
end;


procedure TDMCForm.FormShow(Sender: TObject);
begin
wt:=GetTickCount+1000;
edit1.Text:='';
Edit1.SetFocus;
Button1.Enabled:=false;
end;

end.
