object DForm2: TDForm2
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsNone
  BorderWidth = 1
  Caption = 'DForm2'
  ClientHeight = 673
  ClientWidth = 1018
  Color = 15391952
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  DesignSize = (
    1018
    673)
  PixelsPerInch = 96
  TextHeight = 13
  object pnCaption: TPanel
    Left = 32
    Top = 32
    Width = 513
    Height = 233
    Margins.Left = 20
    Alignment = taLeftJustify
    Anchors = [akTop]
    BevelOuter = bvNone
    Color = 15391952
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -21
    Font.Name = 'Open Sans Semibold'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    DesignSize = (
      513
      233)
    object MSGCaption: TLabel
      Left = 24
      Top = 8
      Width = 401
      Height = 26
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Waning'
      Color = 4797732
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -19
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ExplicitWidth = 625
    end
    object MSGIMG: TImage
      Left = 24
      Top = 42
      Width = 113
      Height = 135
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Proportional = True
      Stretch = True
      Transparent = True
    end
    object MSGUzenet: TLabel
      Left = 176
      Top = 40
      Width = 249
      Height = 81
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Kalibr'#225'l'#225's: Tedd be az EB-0757 etalont!'
      Color = 4797732
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      WordWrap = True
      ExplicitWidth = 473
    end
    object MSG_Cancel: TPanel
      Left = 201
      Top = 139
      Width = 139
      Height = 39
      BevelOuter = bvNone
      Caption = 'Cancel'
      Color = 7361596
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -21
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
      TabStop = True
      OnClick = MSG_CancelClick
    end
    object MSG_Ok: TPanel
      Left = 358
      Top = 139
      Width = 139
      Height = 39
      BevelOuter = bvNone
      Caption = 'OK'
      Color = 7361596
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -21
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      TabStop = True
      Visible = False
      OnClick = MSG_OkClick
    end
    object MSG_No: TPanel
      Left = 201
      Top = 184
      Width = 139
      Height = 39
      BevelOuter = bvNone
      Caption = 'No'
      Color = 7361596
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -21
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 2
      TabStop = True
      OnClick = MSG_NoClick
    end
    object MSG_Yes: TPanel
      Left = 358
      Top = 184
      Width = 139
      Height = 39
      BevelOuter = bvNone
      Caption = 'Yes'
      Color = 7361596
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -21
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 3
      TabStop = True
      OnClick = MSG_YesClick
    end
  end
end
