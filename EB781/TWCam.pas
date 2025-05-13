unit TWCam;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ColorButton;

type
  TTWCamForm = class(TForm)
    Label2: TLabel;
    Panel1: TPanel;
    ColorButton1: TColorButton;
    Panel2: TPanel;
//    procedure FormClick(Sender: TObject);
    procedure RemClick(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  TWCamForm: TTWCamForm;

implementation

{$R *.dfm}

procedure TTWCamForm.FormMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button=MBLEFT then
  begin
    releaseCapture;
    perform(WM_SYSCOMMAND,$F012,0);
  end;
end;

procedure TTWCamForm.RemClick(Sender: TObject);
var
  hDesktop: Hwnd;
  curPos,p:TPoint;
begin


    hDesktop := GetDesktopWindow;
    GetCursorPos(curPos);
    p.X:=10;
    p.Y:=15;
    curPos:=Label2.ClientToScreen(p);
   // Label1.Caption:=IntToStr(p.X)+'  '+IntToStr(p.Y);




    TWCamForm.TransparentColor:=false;
    TWCamForm.Visible:=false;
    TWCamForm.Refresh;
    //click
    mouse_event( MOUSEEVENTF_LEFTUP, 0, 0, 0, 0 );
    Application.ProcessMessages;
    SetCursorPos(curPos.X,curPos.Y);

    Application.ProcessMessages;
    Sleep(200);
    mouse_event( MOUSEEVENTF_LEFTDOWN, 0, 0, 0, 0 );
    Application.ProcessMessages;
    Sleep(200);
    mouse_event( MOUSEEVENTF_LEFTUP, 0, 0, 0, 0 );
    Application.ProcessMessages;
    Application.ProcessMessages;

    Sleep(500);
    Application.ProcessMessages;
  //  Application.ProcessMessages;
    TWCamForm.TransparentColor:=true;

    TWCamForm.Visible:=true;
    TWCamForm.BringToFront;
 //   Form2.Refresh;


end;


procedure TTWCamForm.Button1Click(Sender: TObject);
begin
TWCamForm.Visible:=false;
end;


end.
