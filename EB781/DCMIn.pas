unit DCMIn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls,strutils;

type
  TDCMForm = class(TForm)
    Edit1: TEdit;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    Button2: TButton;
    Button1: TButton;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DCMForm: TDCMForm;
  wt:integer;
  KodMask,an:ansistring;
implementation

{$R *.dfm}





procedure TDCMForm.FormCreate(Sender: TObject);
begin
KodMask:='P÷÷÷÷÷÷/÷ ÷÷÷ ÷÷÷÷ ÷÷÷÷';
end;

procedure TDCMForm.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
//x:integer;
c,d:integer;
s,s2:ansistring;
//ac:ansichar;
begin
    try
    s:=KodMask;
    s2:=edit1.Text;

    c:=1;
    for d:= 1 to length(s2) do
        begin
            while (Kodmask[c]<>'÷') and (c < length(KodMask)) do inc(c);
            if Kodmask[c]='÷' then
                begin
                    s[c]:= s2[d];
                    inc(c);
                end;
        end;

    Label1.Caption:=s;
    Button1.Enabled:=length(s2)=Edit1.MaxLength;

    if (GetTickCount<wt) then exit;
    if (Button1.Enabled)and(key=13) then button1.Click;
    if key=27 then button2.Click;
    finally end;
end;


procedure TDCMForm.FormShow(Sender: TObject);
var
c,d:integer;
begin

edit1.Text:='';
try
  Label1.Caption:=kodmask;

//max hossz
d:=0;
for c := 1 to length(kodMask) do
           if Kodmask[c]='÷' then  inc(d);

Edit1.MaxLength:=d;

wt:=GetTickCount+1000;
Edit1.SetFocus;
Button1.Enabled:=false;
finally end;
end;

end.
