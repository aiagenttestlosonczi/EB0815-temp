unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, IniFiles, VrControls, VrThreads, ComCtrls, ExtCtrls,Jpeg, StdCtrls, FOGUnit;

type
  TForm2 = class(TForm)
    VrTimer1: TVrTimer;
    FOG21_1: TFOG21;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Panel1: TPanel;
    lblLastMAx: TLabel;
    btnFStart: TButton;
    btnFStop: TButton;
    GroupBox2: TGroupBox;
    Label27: TLabel;
    LabelBaudrate: TLabel;
    LabelDevName: TLabel;
    Button6: TButton;
    ButtonClose: TButton;
    ComboBaudrate: TComboBox;
    EditDevName: TComboBox;
    ListBox1: TListBox;
    ButtonOpen: TButton;
    FOGPanel: TPanel;
    YScale: TScrollBar;
    procedure FormCreate(Sender: TObject);
    procedure CompInit(Sender: TObject);
    procedure FOG21_1SaveFormClick(Sender: TObject);
    procedure VrTimer1Timer(Sender: TObject);
    procedure btnFStartClick(Sender: TObject);
    procedure btnFStopClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonCloseClick(Sender: TObject);
    procedure Button6Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;
  init:boolean=true;
implementation

{$R *.dfm}

procedure TForm2.FOG21_1SaveFormClick(Sender: TObject);
var
  bm: TBitmap;
  JPEG:TJpegImage;
  Name:string;
begin
  bm := TBitmap.Create;
  bm :=  GetFormImage;
  Jpeg:=TJpegImage.Create;
  JPEG.CompressionQuality:=50;
  JPEG.Assign(bm);

  Name:=FormatDateTime('yyyymmdd_hhmmss',now);
  Jpeg.SaveToFile(name+'.jpg');

   Jpeg.Free;
   BM.Free;
end;






procedure TForm2.FormCreate(Sender: TObject);
begin

  init:=true;
  DecimalSeparator:=',';

  exePath := ExtractFilePath(application.ExeName);   //  ParamStr(0)
  PrgIni:=TIniFile.Create(exePath+'PrgIni.ini');

  CiklusCnt:=PrgIni.ReadInteger('PRGPar','CiklusSzam',0);

end;

procedure TForm2.VrTimer1Timer(Sender: TObject);
begin
   try
      VrTimer1.Enabled:=false;

      if init then
      begin
       init:=false;
       CompInit(nil);


      end;


      //if FOG1 active
      begin
      FOG21_1.FOGProc(nil);
      lblLastMAx.Caption:=formatfloat('##0.000',FOG21_1.LastMax);
      FOGPanel.Color:=FOG21_1.FOGPanel.Color;

      if NextCntFoto<CiklusCnt then
         begin

              FOG21_1SaveFormClick(nil);
              NextCntFoto:=(Round(CiklusCnt/1000)+1000)*1000;
         end;
      end;
   finally
     VrTimer1.Enabled:=true;
   end;


end;





procedure TForm2.btnFStartClick(Sender: TObject);
begin
FOG21_1.ModeGroupe.ItemIndex:=4;
end;

procedure TForm2.btnFStopClick(Sender: TObject);
begin
FOG21_1.ModeGroupe.ItemIndex:=0;
end;

procedure TForm2.Button6Click(Sender: TObject);
var
Ports:TstringList;
s:string;
begin
  try
    Ports:=TStringlist.create;
    Ports.Sorted:=true;
    FOG21_1.comm1.GetComPortNames(Ports);
    ListBox1.Items.Clear;
    ListBox1.Items.Assign(Ports);

//    for p:=0 to Ports.Count-1 do  ListBox1.Items.Append(Ports[p]);

    editDevName.Items:=Ports;

    s:=PrgIni.readString('PRGPar','FOGPort','COM1');

    EditDevName.ItemIndex:=editDevName.Items.IndexOf(s);

  //  EditDevNameChange(nil);



  finally
    Ports.Free;
  end;
end;

procedure TForm2.ButtonCloseClick(Sender: TObject);
begin
FOG21_1.ButtonCloseClick(nil);
end;

procedure TForm2.ButtonOpenClick(Sender: TObject);
begin
FOG21_1.EditDevName.Text:=EditDevName.Text;
FOG21_1.ButtonOpenClick(nil);
end;

procedure TForm2.CompInit(Sender: TObject);
begin
  FOG21_1.FormCreate(nil);
  FOG21_1.LoadHWPar(nil);
end;

end.
