unit WebHelp;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, OleCtrls, SHDocVw;

type
  TfrmWebHelp = class(TForm)
    wbHelp: TWebBrowser;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWebHelp: TfrmWebHelp;

implementation

{$R *.dfm}

procedure TfrmWebHelp.FormClose(Sender: TObject; var Action: TCloseAction);
begin
frmWebHelp.wbHelp.Stop;
end;

end.
