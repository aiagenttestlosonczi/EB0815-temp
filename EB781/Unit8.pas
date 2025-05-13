unit Dlg2020;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls;

type
  TDLG2020 = class(TForm)
    btnBelep: TPanel;
    procedure btnBelepClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DLG2020: TDLG2020;

implementation

{$R *.dfm}

procedure TDLG2020.btnBelepClick(Sender: TObject);
begin
close;
end;

end.
