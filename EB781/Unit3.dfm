object Form3: TForm3
  Left = 244
  Top = 260
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'K'#233'zi m'#233'r'#233's'
  ClientHeight = 268
  ClientWidth = 467
  Color = clMoneyGreen
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -19
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = showform
  PixelsPerInch = 96
  TextHeight = 24
  object Label1: TLabel
    Left = 120
    Top = 128
    Width = 123
    Height = 24
    Caption = '1. Furatpozici'#243
  end
  object Label2: TLabel
    Left = 120
    Top = 80
    Width = 137
    Height = 24
    Caption = 'Besz'#250'r'#225'spoz'#237'ci'#243
  end
  object Label3: TLabel
    Left = 120
    Top = 40
    Width = 138
    Height = 24
    Caption = 'Homlokt'#225'vols'#225'g:'
  end
  object Label4: TLabel
    Left = 120
    Top = 176
    Width = 123
    Height = 24
    Caption = '2. Furatpozici'#243
  end
  object Edit1: TEdit
    Left = 280
    Top = 128
    Width = 121
    Height = 32
    Color = clInfoBk
    TabOrder = 2
    Text = 'Edit1'
    OnKeyPress = filtnr
  end
  object Edit2: TEdit
    Left = 280
    Top = 176
    Width = 121
    Height = 32
    Color = clInfoBk
    TabOrder = 3
    Text = 'Edit2'
    OnKeyPress = filtnr
  end
  object Edit3: TEdit
    Left = 280
    Top = 80
    Width = 121
    Height = 32
    Color = clInfoBk
    TabOrder = 1
    Text = 'Edit3'
    OnKeyPress = filtnr
  end
  object Edit4: TEdit
    Left = 280
    Top = 32
    Width = 121
    Height = 32
    Color = clInfoBk
    TabOrder = 0
    Text = 'Edit4'
    OnKeyPress = filtnr
  end
  object Button1: TButton
    Left = 328
    Top = 240
    Width = 75
    Height = 25
    Caption = 'OK'
    TabOrder = 4
    OnClick = KeziOK
  end
end
