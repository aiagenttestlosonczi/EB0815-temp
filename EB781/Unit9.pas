unit Unit9;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TDebugForm = class(TForm)
    Memo1: TMemo;
    DebugActive: TCheckBox;
    cbAutoClr: TCheckBox;
    memoMseq: TMemo;
    Panel1: TPanel;
    cbStopLog: TCheckBox;
    procedure Memo1DblClick(Sender: TObject);
    procedure memoMseqDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DebugForm: TDebugForm;

implementation

{$R *.dfm}

procedure TDebugForm.Memo1DblClick(Sender: TObject);
begin
Memo1.Lines.Clear;
end;

procedure TDebugForm.memoMseqDblClick(Sender: TObject);
begin
  memoMseq.Lines.Clear;
end;

end.
