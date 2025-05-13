unit Unit3;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TForm3 = class(TForm)
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Edit4: TEdit;
    Button1: TButton;
    procedure KeziOK(Sender: TObject);
    procedure showform(Sender: TObject);
    procedure filtnr(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form3: TForm3;

implementation

uses formMain;

{$R *.dfm}

procedure TForm3.KeziOK(Sender: TObject);
var
s:string;
begin
try
s:=edit1.Text; edit1.Text:='';edit1.Text:=floattostr(strtofloat(s));
if  edit2.Visible then s:=edit2.Text; edit2.Text:='';edit2.Text:=floattostr(strtofloat(s));
s:=edit3.Text; edit3.Text:='';edit3.Text:=floattostr(strtofloat(s));
s:=edit4.Text; edit4.Text:='';edit4.Text:=floattostr(strtofloat(s));

//if frmMain.etabla.Cells[13,10]='' then
frmMain.etabla.Cells[13,10]:=edit4.Text;
frmMain.etabla.Cells[13,11]:=edit3.Text;
frmMain.etabla.Cells[13,12]:=edit1.Text;
if edit2.Visible then frmMain.etabla.Cells[13,13]:=edit2.Text;
///formMain.mertdb:=0;
except
messagedlg('Minden méretet ki kell tölteni!',mtError,[mbOk],0);
end;

form3.Close;

end;


procedure TForm3.showform(Sender: TObject);
begin
if frmMain.rajzszam.itemindex<3 then edit2.Visible:=false
                                 else edit2.Visible:=true;
label4.Visible:=edit2.Visible;
Edit1.Text:='';
edit2.Text:='';
edit3.Text:='';
edit4.Text:='';
end;



procedure TForm3.filtnr(Sender: TObject; var Key: Char);
begin
if key = #13 then KeziOK(sender);
if key = #8 then exit;
if key=',' then exit;
if ((key < '0') or (key >'9')) then key:=#$0;

end;

end.
