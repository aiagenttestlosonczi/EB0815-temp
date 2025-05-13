object DCMForm: TDCMForm
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'DCMForm'
  ClientHeight = 222
  ClientWidth = 575
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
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
    OnKeyUp = FormKeyDown
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 559
    Height = 137
    Caption = 'DMC bevitel'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 35
      Width = 521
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
    object Button2: TButton
      Left = 354
      Top = 103
      Width = 88
      Height = 25
      Caption = 'M'#233'gse'
      ModalResult = 2
      TabOrder = 0
    end
    object Button1: TButton
      Left = 446
      Top = 103
      Width = 91
      Height = 25
      Caption = 'K'#243'dbevitel'
      ModalResult = 1
      TabOrder = 1
    end
  end
end
