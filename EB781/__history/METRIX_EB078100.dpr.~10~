program METRIX_EB078100;





{$R 'FontResource.res' 'FontResource.rc'}

uses
  Forms,
  windows,
  dialogs,
  Messages,
  SysUtils,
  Unit1 in 'Unit1.pas' {dialog},
  Unit2 in 'Unit2.pas' {Nagyito_ablak},
  Unit5 in 'Unit5.pas' {Form5},
  DCMIn in 'DCMIn.pas' {DCMForm},
  FTUnit in 'FTUnit.pas' {FTForm},
  FOGUnit in '..\_FOG21_Component\FOGUnit.pas' {FOG21: TFrame},
  SPlashUnit in 'SPlashUnit.pas' {Splash},
  WebHelp in 'WebHelp.pas' {frmWebHelp},
  Unit9 in 'Unit9.pas' {DebugForm},
  TWCam in 'TWCam.pas' {TWCamForm},
  formMain in 'formMain.pas' {frmMain},
  IniLang2 in 'IniLang2.pas',
  UnitIoSettings in 'UnitIoSettings.pas' {fromIoLayout},
  commonTypes in 'commonTypes.pas',
  tableHandler in 'tableHandler.pas',
  IP_StrHandler in 'IP_StrHandler.pas',
  csvHandler in 'csvHandler.pas';

{$R *.RES}

 var
  h:longint;

 begin
    if not FileExists('Teszt.txt') then

    begin
          h:=windows.FindWindow(nil,'GS45.dpr');
          if h=0 then
            begin
                sleep(100);

                h:=windows.FindWindow(nil,'Nagyito');
                if not(0=h) then
                  begin
                     BringWindowToTop(h);
                     messagedlg('The METRIX program is already running!',mtInformation,[mbOk],0);     //then     ,mbCancel
                     exit;      //mrcancel= 2
                  end;
          end;
    end;

  Application.Initialize;
  Application.Title := 'METRIX Robot';
  Splash := TSplash.Create(nil) ; Splash.Show; Splash.Update;


  Application.CreateForm(TfrmMain, frmMain);
  Application.CreateForm(TFTForm, FTForm);
  Application.CreateForm(TForm5, Form5);
  Application.CreateForm(Tdialog, dialog);
  Application.CreateForm(TDCMForm, DCMForm);
  Application.CreateForm(TNagyito_ablak, Nagyito_ablak);
  Application.CreateForm(TfrmWebHelp, frmWebHelp);
  Application.CreateForm(TDebugForm, DebugForm);
  Application.CreateForm(TTWCamForm, TWCamForm);
  Application.CreateForm(TfromIoLayout, fromIoLayout);
  // Application.CreateForm(TSplash, Splash);
  SetPriorityClass(GetCurrentProcess(), HIGH_PRIORITY_CLASS);

  frmMain.FormsInit;
  //frmMain.FormCreate(nil);
  Splash.Hide; Splash.Free;
  Application.Run;
end.
