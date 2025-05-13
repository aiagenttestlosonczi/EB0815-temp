unit DUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, ImgList, StdCtrls;

type
  TDForm2 = class(TForm)
    pnCaption: TPanel;
    MSGCaption: TLabel;
    MSGIMG: TImage;
    MSGUzenet: TLabel;
    MSG_Cancel: TPanel;
    MSG_Ok: TPanel;
    MSG_No: TPanel;
    MSG_Yes: TPanel;
    procedure FormCreate(Sender: TObject);
    procedure MSG_YesClick(Sender: TObject);
    procedure MSG_NoClick(Sender: TObject);
    procedure MSG_OkClick(Sender: TObject);
    procedure MSG_CancelClick(Sender: TObject);
 //   function  MMess(mt:
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DForm2: TDForm2;

implementation

{$R *.dfm}

procedure TDForm2.FormCreate(Sender: TObject);
begin
  Img1.Picture.Icon.Handle := LoadImage(0,IDI_WARNING,IMAGE_ICON,0,0, LR_SHARED );   //    LR_DEFAULTSIZE or
end;


procedure TDForm2.MSG_OkClick(Sender: TObject);
begin
  close;
end;

procedure TDForm2.MSG_YesClick(Sender: TObject);
begin
     Img1.Picture.Icon.Handle := LoadImage( 0,IDI_INFORMATION , IMAGE_ICON, 0, 0, LR_DEFAULTSIZE or LR_SHARED );
end;

procedure TDForm2.MSG_CancelClick(Sender: TObject);
begin
      Img1.Picture.Icon.Handle := LoadImage( 0,IDI_INFORMATION , IMAGE_ICON, 0, 0, LR_DEFAULTSIZE or LR_SHARED );
end;

procedure TDForm2.MSG_NoClick(Sender: TObject);
begin
     Img1.Picture.Icon.Handle := LoadImage( 0, IDI_WARNING, IMAGE_ICON, 0, 0, LR_DEFAULTSIZE or LR_SHARED );
end;

end.
