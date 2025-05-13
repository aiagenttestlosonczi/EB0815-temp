program FOG2021V2;

uses
  Forms,
  Unit2 in 'Unit2.pas' {Form2},
  FOGUnit in 'FOGUnit.pas' {FOG21: TFrame};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
