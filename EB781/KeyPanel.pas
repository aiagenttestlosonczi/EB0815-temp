unit KeyPanel;

interface

uses
  SysUtils, Classes, Controls, ExtCtrls;

type
  TKeyPanel = class(TPanel)
  private
    { Private declarations }
  protected
    { Protected declarations }
  public
    { Public declarations }
  published
    { Published declarations }
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('Sample', [TKeyPanel]);
end;

end.
