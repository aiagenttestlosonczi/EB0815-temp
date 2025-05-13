unit MSGUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ColorButton, ExtCtrls;

type
  TMSGForm = class(TForm)
    MSG_Panel: TPanel;
    MSGIMG: TImage;
    MSGUzenet: TLabel;
    Panel5: TPanel;
    MSGCaption: TLabel;
    MSG_No: TColorButton;
    MSG_Cancel: TColorButton;
    MSG_Yes: TColorButton;
    MSG_Ok: TColorButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MSGForm: TMSGForm;

implementation

{$R *.dfm}

end.
