object DMCForm: TDMCForm
  Left = 0
  Top = 0
  Caption = 'DMCForm'
  ClientHeight = 254
  ClientWidth = 465
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Edit1: TEdit
    Left = 40
    Top = 43
    Width = 153
    Height = 21
    MaxLength = 18
    NumbersOnly = True
    TabOrder = 0
    OnKeyDown = FormKeyDown
    OnKeyUp = FormKeyDown
  end
  object Button1: TButton
    Left = 350
    Top = 214
    Width = 91
    Height = 25
    Caption = 'Oke'
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 256
    Top = 214
    Width = 88
    Height = 25
    Caption = 'M'#233'gse'
    ModalResult = 2
    TabOrder = 2
  end
  object GroupBox1: TGroupBox
    Left = 24
    Top = 21
    Width = 417
    Height = 164
    Caption = 'DMC '
    TabOrder = 3
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 385
      Height = 49
      Alignment = taCenter
      AutoSize = False
      Caption = 'P-----/------------'
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -32
      Font.Name = 'Lucida Console'
      Font.Pitch = fpFixed
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
    end
  end
end
