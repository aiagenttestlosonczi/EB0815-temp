object MSGForm: TMSGForm
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'MSGForm'
  ClientHeight = 309
  ClientWidth = 645
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  DesignSize = (
    645
    309)
  PixelsPerInch = 96
  TextHeight = 13
  object MSG_Panel: TPanel
    Left = 20
    Top = 31
    Width = 553
    Height = 182
    Margins.Left = 0
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 0
    ParentCustomHint = False
    Alignment = taLeftJustify
    Anchors = []
    BevelEdges = []
    BevelOuter = bvNone
    BorderWidth = 1
    BorderStyle = bsSingle
    Color = 15391952
    Ctl3D = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -21
    Font.Name = 'Open Sans Semibold'
    Font.Style = []
    ParentBackground = False
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 0
    Visible = False
    DesignSize = (
      551
      180)
    object MSGIMG: TImage
      Left = 27
      Top = 40
      Width = 54
      Height = 55
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Proportional = True
      Stretch = True
      Transparent = True
    end
    object MSGUzenet: TLabel
      Left = 91
      Top = 34
      Width = 424
      Height = 81
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = #220'dv. a METRIX-ben'
      Color = 15391952
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      WordWrap = True
      ExplicitWidth = 406
    end
    object Panel5: TPanel
      Left = 1
      Top = 1
      Width = 549
      Height = 28
      Align = alTop
      BevelOuter = bvNone
      Color = 4797732
      ParentBackground = False
      TabOrder = 4
      DesignSize = (
        549
        28)
      object MSGCaption: TLabel
        AlignWithMargins = True
        Left = 10
        Top = 1
        Width = 512
        Height = 26
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'Warning'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -19
        Font.Name = 'Open Sans Semibold'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Transparent = True
        ExplicitWidth = 335
      end
    end
    object MSG_No: TColorButton
      Left = 260
      Top = 139
      Width = 99
      Height = 31
      Caption = 'Nem'
      ElevationRequired = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clCream
      Font.Height = -16
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      ClickColor = clSkyBlue
      HoverColor = 11765862
      ColorFace = 7361596
      ColorHot = 11765862
      ColorClick = clSkyBlue
      EdgeWidth = 3
      FramePen.Width = 2
      EdgePen.Color = clMedGray
      EdgePen.Style = psDot
      Color = 7361596
    end
    object MSG_Cancel: TColorButton
      Left = 261
      Top = 139
      Width = 99
      Height = 31
      Caption = 'M'#233'gsem'
      ElevationRequired = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clCream
      Font.Height = -16
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ClickColor = clSkyBlue
      HoverColor = 11765862
      ColorFace = 7361596
      ColorHot = 11765862
      ColorClick = clSkyBlue
      EdgeWidth = 3
      FramePen.Width = 2
      EdgePen.Color = clMedGray
      EdgePen.Style = psDot
      Color = 7361596
    end
    object MSG_Yes: TColorButton
      Left = 389
      Top = 140
      Width = 99
      Height = 31
      Caption = 'Igen'
      ElevationRequired = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clCream
      Font.Height = -16
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      ClickColor = clSkyBlue
      HoverColor = 11765862
      ColorFace = 7361596
      ColorHot = 11765862
      ColorClick = clSkyBlue
      EdgeWidth = 3
      FramePen.Width = 2
      EdgePen.Color = clMedGray
      EdgePen.Style = psDot
      Color = 7361596
    end
    object MSG_Ok: TColorButton
      Left = 388
      Top = 140
      Width = 99
      Height = 31
      Caption = 'Rendben'
      ElevationRequired = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clCream
      Font.Height = -16
      Font.Name = 'Open Sans Semibold'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      ClickColor = clSkyBlue
      HoverColor = 11765862
      ColorFace = 7361596
      ColorHot = 11765862
      ColorClick = clSkyBlue
      EdgeWidth = 3
      FramePen.Width = 2
      EdgePen.Color = clMedGray
      EdgePen.Style = psDot
      Color = 7361596
    end
  end
end
