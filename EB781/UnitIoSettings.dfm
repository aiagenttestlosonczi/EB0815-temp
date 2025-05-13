object fromIoLayout: TfromIoLayout
  Left = 0
  Top = 0
  Caption = 'I/O Layout settings'
  ClientHeight = 432
  ClientWidth = 762
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object pnlHdr: TPanel
    Left = 0
    Top = 0
    Width = 762
    Height = 57
    Align = alTop
    TabOrder = 0
    object lblHdr: TLabel
      Left = 186
      Top = 1
      Width = 575
      Height = 55
      Align = alClient
      Alignment = taCenter
      Caption = 
        'M'#243'dos'#237't'#225'sok '#233'rv'#233'nybe l'#233'ptet'#233's'#233'hez '#250'jra kell ind'#237'tani a METRIX-et' +
        '!'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
      ExplicitLeft = 190
      ExplicitTop = -3
    end
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 185
      Height = 55
      Align = alLeft
      TabOrder = 0
      object lbl3: TLabel
        Left = 1
        Top = 1
        Width = 183
        Height = 32
        Align = alClient
        Caption = 'Portok:'
        ExplicitWidth = 35
        ExplicitHeight = 13
      end
      object cbPortGroups: TComboBox
        Left = 1
        Top = 33
        Width = 183
        Height = 21
        Align = alBottom
        ItemHeight = 13
        TabOrder = 0
        OnChange = cbPortGroupsChange
        ExplicitLeft = -4
        ExplicitTop = 30
      end
    end
  end
  object pnlBtns: TPanel
    Left = 0
    Top = 371
    Width = 762
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 376
    object btnInfoChange: TSpeedButton
      Left = 76
      Top = 1
      Width = 128
      Height = 39
      Align = alLeft
      AllowAllUp = True
      GroupIndex = 1
      Caption = 'Inf'#243' m'#243'dos'#237't'#225's'
      OnClick = btnInfoChangeClick
      ExplicitLeft = 223
      ExplicitTop = 5
    end
    object btnAssign: TButton
      Left = 1
      Top = 1
      Width = 75
      Height = 39
      Align = alLeft
      Caption = 'T'#225'rs'#237't'#225's'
      TabOrder = 0
      OnClick = btnAssignClick
      ExplicitLeft = -5
      ExplicitTop = 5
    end
    object btnWriteFile: TButton
      Left = 620
      Top = 1
      Width = 141
      Height = 39
      Align = alRight
      Caption = 'Ment'#233's'
      TabOrder = 1
    end
    object btnReadFromFile: TButton
      Left = 479
      Top = 1
      Width = 141
      Height = 39
      Align = alRight
      Caption = 'Olvas'#225's'
      TabOrder = 2
    end
    object btnDeAssign: TButton
      Left = 338
      Top = 1
      Width = 141
      Height = 39
      Align = alRight
      Caption = 'T'#225'rs'#237't'#225's t'#246'rl'#233'se'
      TabOrder = 3
      ExplicitLeft = 332
      ExplicitTop = -3
    end
  end
  object pnlStatus: TPanel
    Left = 0
    Top = 412
    Width = 762
    Height = 20
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 417
    object lbllblSatus: TLabel
      Left = 1
      Top = 1
      Width = 760
      Height = 18
      Align = alClient
      Caption = 'lbllblSatus'
      ExplicitLeft = 0
      ExplicitTop = 5
    end
  end
  object pnlDevPort: TPanel
    Left = 0
    Top = 57
    Width = 185
    Height = 314
    Align = alLeft
    TabOrder = 3
    ExplicitLeft = 185
    object Label1: TLabel
      Left = 1
      Top = 1
      Width = 183
      Height = 13
      Align = alTop
      Alignment = taCenter
      Caption = 'lbl dev IOs'
      ExplicitWidth = 51
    end
    object listDevPorts: TListBox
      Left = 1
      Top = 14
      Width = 183
      Height = 210
      Align = alClient
      ItemHeight = 13
      TabOrder = 0
      ExplicitLeft = -3
      ExplicitTop = 8
    end
    object memoPortInfo: TMemo
      Left = 1
      Top = 224
      Width = 183
      Height = 89
      Align = alBottom
      BorderStyle = bsNone
      Color = clMenu
      ReadOnly = True
      TabOrder = 1
      ExplicitLeft = -3
      ExplicitTop = 220
    end
  end
  object pnlLeft: TPanel
    Left = 185
    Top = 57
    Width = 185
    Height = 314
    Align = alLeft
    TabOrder = 4
    ExplicitLeft = 0
    object lbl1: TLabel
      Left = 1
      Top = 1
      Width = 183
      Height = 13
      Align = alTop
      Alignment = taCenter
      Caption = 'METRIX v'#225'ltoz'#243'k'
      ExplicitWidth = 80
    end
    object listPlcVariables: TListBox
      Left = 1
      Top = 14
      Width = 183
      Height = 210
      Align = alClient
      ItemHeight = 13
      TabOrder = 0
      ExplicitLeft = 5
      ExplicitTop = 20
    end
    object memoVarInfo: TMemo
      Left = 1
      Top = 224
      Width = 183
      Height = 89
      Align = alBottom
      BorderStyle = bsNone
      Color = clMenu
      ReadOnly = True
      TabOrder = 1
      ExplicitLeft = 5
      ExplicitTop = 220
    end
  end
  object pnlRight: TPanel
    Left = 370
    Top = 57
    Width = 392
    Height = 314
    Align = alClient
    TabOrder = 5
    object lbl2: TLabel
      Left = 1
      Top = 1
      Width = 390
      Height = 13
      Align = alTop
      Caption = 'T'#225'rs'#237'tott v'#225'ltoz'#243'k'
      ExplicitWidth = 84
    end
    object strGrid: TJvStringGrid
      Left = 1
      Top = 14
      Width = 390
      Height = 299
      Align = alClient
      ColCount = 4
      FixedCols = 0
      RowCount = 2
      TabOrder = 0
      Alignment = taLeftJustify
      FixedFont.Charset = DEFAULT_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -11
      FixedFont.Name = 'Tahoma'
      FixedFont.Style = []
      ExplicitLeft = 5
      ExplicitTop = 10
    end
  end
end
