program Fog21Comp;

uses
  Forms,
  FOGUnit in 'FOGUnit.pas' ;//{FOG21: TFrame};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFOG21, FOG21);
  Application.Run;
end.
