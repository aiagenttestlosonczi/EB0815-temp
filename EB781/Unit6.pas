unit Unit6;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ImgList, IWImageList, StdCtrls, jpeg, ExtCtrls;

type
  TForm6 = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    lblMuv: TLabel;
    M2: TLabel;
    M3: TLabel;
    M4: TLabel;
    M1: TLabel;
    btnNext: TButton;
    btnMegse: TButton;
    M5: TLabel;
    MindenOk: TButton;
    Button2: TButton;
    M6: TLabel;
    M7: TLabel;
    M8: TLabel;
    M9: TLabel;
    M10: TLabel;
    procedure SetPath(P: string);
    procedure Alap(Sender: TObject);
    procedure Atallitva(Sender: TObject);
    procedure SetLS_OP100;
    procedure SetLS_OP130;
    procedure SetLS_OP20;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form6: TForm6;
  path:string;
  ASeq:integer;
  FType:integer;
implementation

{$R *.dfm}

procedure TForm6.SetLS_OP20;
begin
      M1.Caption:='  1.  Csúcsot átállítani!';
      M2.Caption:='  2.  Végmérõ elemeket hosszirányban átállítani!';
      M3.Caption:='  3.  Homloktapintót radiálisan beállítani!';
      M4.Caption:='  4.  Ütközõlapot átszerelni!';
      M5.Caption:=' 5.  Etalont lecserélni!';

      //M5.visible:=False;
      M6.visible:=False;
      M7.visible:=False;
      M8.visible:=False;
      M9.visible:=False;
      M10.visible:=false;
end;


procedure TForm6.SetLS_OP100;
begin
      M1.Caption:='  1.  Két fajta átmérõfej van. Cserélni és beállítani a jelöléshez!';
      M2.Caption:='  2.  Hajtás: két állása van átcsavarozni!';
      M3.Caption:='  3.  Hosszmérõtomb: ütközõt átállítani és ütköztetni!';
      M4.Caption:='  4.  Csucs: ütközõt átállítani és ütköztetni!';
      M5.Caption:='  5.  Távtartógyûrû: kicserélni a megfelelõre!';
      M6.Caption:='  6.  Ütközõlap: ütközõt átállítani és ütköztetni!';
      M7.Caption:='  7.  Lökéscsillapítót, mérõtapintót átszerelni (burkolat alatt vannak)!';
      M8.Caption:='  8.  Homlok tapintó: megfelelõ helyre átállítani!';
      M9.Caption:='  9.  Hossz.bázis: megfelelö helyre átcsavarozni!';

      M10.Caption:=' 10.  Etalont lecserélni!';
      M10.visible:=true;
end;


procedure TForm6.SetLS_OP130;
begin
      M1.Caption:='  1.  Jobb oldali homloktámaszt átállítani!';
      M2.Caption:='  2.  Görgõs támaszt áthelyezni a megfelelõ horonyba!';
      M3.Caption:='  3.  Jobb oldali mérõfej tartót átállítani!';
      M4.Caption:='  4.  Homlokütés mérõn a tapintót áthelyezni!';
      M5.Caption:='  5.  Oldalszán ütközõn a távtartót kicserélni!';
      M6.Caption:='  6.  Oldalszán ütközõlapot átállítani!';

      M7.Caption:=' 7.  Etalont lecserélni!';

      M7.visible:=True;
      M8.visible:=False;
      M9.visible:=False;
      M10.visible:=false;
end;


procedure TForm6.SetPath(P: string);
begin
   path:=p;
end;


procedure TForm6.Atallitva(Sender: TObject);
begin

   if Aseq<1 then Aseq:=1;
   MindenOk.Enabled:=false;


        if (Sender=btnNext) and (ASeq<11) then
            begin
                inc(ASeq);
                if (ASeq=2) and not M2.visible then  ASeq:=11;
                if (ASeq=3) and not M3.visible then  ASeq:=11;
                if (ASeq=4) and not M4.visible then  ASeq:=11;
                if (ASeq=5) and not M5.visible then  ASeq:=11;
                if (ASeq=6) and not M6.visible then  ASeq:=11;
                if (ASeq=7) and not M7.visible then  ASeq:=11;
                if (ASeq=8) and not M8.visible then  ASeq:=11;
                if (ASeq=9)  and not M9.visible then  ASeq:=11;
                if (ASeq=10)  and not M10.visible then  ASeq:=11;

            end;

        if (Sender=btnMegse) and (ASeq>1) then
            begin
                dec(ASeq);

                if (ASeq=10)and not M10.visible then  ASeq:=9;
                if (ASeq=9) and not M9.visible then  ASeq:=8;
                if (ASeq=8) and not M8.visible then  ASeq:=7;
                if (ASeq=7) and not M7.visible then  ASeq:=6;
                if (ASeq=6) and not M6.visible then  ASeq:=5;
                if (ASeq=5) and not M5.visible then  ASeq:=4;

                if (ASeq=4) and not M4.visible then  ASeq:=3;
                if (ASeq=3) and not M3.visible then  ASeq:=2;
                if (ASeq=2) and not M2.visible then  ASeq:=1;
            end;


   case ASeq of
   1:begin
        lblMuv.Caption:=M1.Caption;
        lblMuv.color:=clYellow;
        M1.Color:=$005151FF;
        M2.Color:=$005151FF;
        M3.Color:=$005151FF;
        M4.Color:=$005151FF;
        M5.Color:=$005151FF;
        M6.Color:=$005151FF;
        M7.Color:=$005151FF;
        M8.Color:=$005151FF;
        M9.Color:=$005151FF;
        M10.Color:=$005151FF;
        if FileExists(path+'F1.jpg') then Image1.Picture.LoadFromFile(path+'F1.jpg')
                                     else Image1.picture:=nil;
      end;
   2:begin
        lblMuv.Caption:=M2.Caption;
        lblMuv.color:=clYellow;
        M1.Color:=clLime;
        M2.Color:=$005151FF;
        M3.Color:=$005151FF;
        M4.Color:=$005151FF;
        M5.Color:=$005151FF;
        M6.Color:=$005151FF;
        M7.Color:=$005151FF;
        M8.Color:=$005151FF;
        M9.Color:=$005151FF;
        M10.Color:=$005151FF;
        if FileExists(path+'F2.jpg') then Image1.Picture.LoadFromFile(path+'F2.jpg')
                                     else Image1.picture:=nil;
      end;

   3:begin
        lblMuv.Caption:=M3.Caption;
        lblMuv.color:=clYellow;
        M1.Color:=clLime;
        M2.Color:=clLime;
        M3.Color:=$005151FF;
        M4.Color:=$005151FF;
        M5.Color:=$005151FF;
        M6.Color:=$005151FF;
        M7.Color:=$005151FF;
        M8.Color:=$005151FF;
        M9.Color:=$005151FF;
        M10.Color:=$005151FF;
        if FileExists(path+'F3.jpg') then Image1.Picture.LoadFromFile(path+'F3.jpg')
                                     else Image1.picture:=nil;
      end;
   4:begin
        lblMuv.Caption:=M4.Caption;
        lblMuv.color:=clYellow;
        M1.Color:=clLime;
        M2.Color:=clLime;
        M3.Color:=clLime;
        M4.Color:=$005151FF;
        M5.Color:=$005151FF;
        M6.Color:=$005151FF;
        M7.Color:=$005151FF;
        M8.Color:=$005151FF;
        M9.Color:=$005151FF;
        M10.Color:=$005151FF;
        if FileExists(path+'F4.jpg') then Image1.Picture.LoadFromFile(path+'F4.jpg')
                                     else Image1.picture:=nil;
      end;

   5:begin
        lblMuv.Caption:=M5.Caption;
        lblMuv.color:=clYellow;
        M1.Color:=clLime;
        M2.Color:=clLime;
        M3.Color:=clLime;
        M4.Color:=clLime;
        M5.Color:=$005151FF;
        M6.Color:=$005151FF;
        M7.Color:=$005151FF;
        M8.Color:=$005151FF;
        M9.Color:=$005151FF;
        M10.Color:=$005151FF;
        if FileExists(path+'F5.jpg') then Image1.Picture.LoadFromFile(path+'F5.jpg')
                                     else Image1.picture:=nil;
      end;


  6:begin
        lblMuv.Caption:=M6.Caption;
        lblMuv.color:=clYellow;
        M1.Color:=clLime;
        M2.Color:=clLime;
        M3.Color:=clLime;
        M4.Color:=clLime;
        M5.Color:=clLime;
        M6.Color:=$005151FF;
        M7.Color:=$005151FF;
        M8.Color:=$005151FF;
        M9.Color:=$005151FF;
        M10.Color:=$005151FF;
        if FileExists(path+'F6.jpg') then Image1.Picture.LoadFromFile(path+'F6.jpg')
                                     else Image1.picture:=nil;
      end;

  7:begin
        lblMuv.Caption:=M7.Caption;
        lblMuv.color:=clYellow;
        M1.Color:=clLime;
        M2.Color:=clLime;
        M3.Color:=clLime;
        M4.Color:=clLime;
        M5.Color:=clLime;
        M6.Color:=clLime;
        M7.Color:=$005151FF;
        M8.Color:=$005151FF;
        M9.Color:=$005151FF;
        M10.Color:=$005151FF;
        if FileExists(path+'F7.jpg') then Image1.Picture.LoadFromFile(path+'F7.jpg')
                                     else Image1.picture:=nil;
      end;

  8:begin
        lblMuv.Caption:=M8.Caption;
        lblMuv.color:=clYellow;
        M1.Color:=clLime;
        M2.Color:=clLime;
        M3.Color:=clLime;
        M4.Color:=clLime;
        M5.Color:=clLime;
        M6.Color:=clLime;
        M7.Color:=clLime;
        M8.Color:=$005151FF;
        M9.Color:=$005151FF;
        M10.Color:=$005151FF;
        if FileExists(path+'F8.jpg') then Image1.Picture.LoadFromFile(path+'F8.jpg')
                                     else Image1.picture:=nil;
      end;

   9:begin
        lblMuv.Caption:=M9.Caption;
        lblMuv.color:=clYellow;
        M1.Color:=clLime;
        M2.Color:=clLime;
        M3.Color:=clLime;
        M4.Color:=clLime;
        M5.Color:=clLime;
        M6.Color:=clLime;
        M7.Color:=clLime;
        M8.Color:=clLime;
        M9.Color:=$005151FF;
        M10.Color:=$005151FF;
        if FileExists(path+'F9.jpg') then Image1.Picture.LoadFromFile(path+'F9.jpg')
                                     else Image1.picture:=nil;
      end;


    10:begin
        lblMuv.Caption:=M10.Caption;
        lblMuv.color:=clYellow;
        M1.Color:=clLime;
        M2.Color:=clLime;
        M3.Color:=clLime;
        M4.Color:=clLime;
        M5.Color:=clLime;
        M6.Color:=clLime;
        M7.Color:=clLime;
        M8.Color:=clLime;
        M9.Color:=clLime;
        M10.Color:=$005151FF;
        if FileExists(path+'F10.jpg') then Image1.Picture.LoadFromFile(path+'F10.jpg')
                                      else Image1.picture:=nil;
      end;





   11:begin
        lblMuv.Caption:='  Átállítás kész!    Ellenõrizd újra az átállítást!';
        lblMuv.color:=clLime;
        M1.Color:=clLime;
        M2.Color:=clLime;
        M3.Color:=clLime;
        M4.Color:=clLime;
        M5.Color:=clLime;
        M6.Color:=clLime;
        M7.Color:=clLime;
        M8.Color:=clLime;
        M9.Color:=clLime;
        M10.Color:=clLime;
       // Image1.picture:=nil;
        MindenOk.Enabled:=true;

      end;
   end;



end;

procedure TForm6.Alap(Sender: TObject);
begin
  ASeq:=0;Atallitva(sender);
end;



end.
