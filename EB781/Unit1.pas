unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask;

type
  Tdialog = class(TForm)
    OK: TButton;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    azonosito: TEdit;
    darabjel: TEdit;
    Button1: TButton;
    rajzszam_info: TEdit;
    procedure brszamKeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);

  private
    { Private declarations }
  public
    uzenet : String;
  end;

var
  dialog: Tdialog;
implementation

uses  formMain;
{$R *.dfm}


procedure Tdialog.brszamKeyPress(Sender: TObject; var Key: Char);
begin
  if Key=#8 Then Exit;
  if (Sender as Tedit).Name='brszam'
      Then if (Key<'0') or (Key>'9') Then Key:=#0;
  if (Sender as Tedit).Name='darabjel'
      Then
        if not( ((Key>='0') and (Key<='9')) or
                ((Key>='_') and (Key<='z')) or
                ((Key>='A') and (Key<='Z')) or
                ((Key>=' ') and (Key<=#$2f)))
              Then Key:=#0;

end;


procedure Tdialog.FormActivate(Sender: TObject);
begin
// dialog.azonosito.Text:=frmmain.dolgaz.text;
 dialog.rajzszam_info.Text:=frmmain.rajzszam.text;
// dialog.darabjel.Text:='';//dialog_db;
//14.06.11. dialog.brszam.Text:=dialog_br;
 FocusControl(darabjel);
end;

end.
