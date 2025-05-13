unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TNagyito_ablak = class(TForm)
    Label1: TLabel;
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Nagyito_ablak: TNagyito_ablak;

implementation

{$R *.dfm}

procedure TNagyito_ablak.FormResize(Sender: TObject);
begin
//label1.Font.Size:=  round((Nagyito_ablak.Height-15)*0.5);
label1.Font.Size:=  round((label1.Height-10)*0.5);

end;

end.
