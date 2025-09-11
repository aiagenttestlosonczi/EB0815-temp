object fromIoLayout: TfromIoLayout
  Left = 0
  Top = 0
  Caption = 'I/O Layout settings'
  ClientHeight = 465
  ClientWidth = 821
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 106
  TextHeight = 14
  object pnlHdr: TPanel
    Left = 0
    Top = 0
    Width = 821
    Height = 61
    Align = alTop
    TabOrder = 0
    object lblHdr: TLabel
      Left = 200
      Top = 1
      Width = 620
      Height = 59
      Align = alClient
      Alignment = taCenter
      Caption = 
        'M'#243'dos'#237't'#225'sok '#233'rv'#233'nybe l'#233'ptet'#233's'#233'hez '#250'jra kell ind'#237'tani a METRIX-et' +
        '!'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -22
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
      ExplicitWidth = 535
      ExplicitHeight = 54
    end
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 199
      Height = 59
      Align = alLeft
      TabOrder = 0
      object lbl3: TLabel
        Left = 1
        Top = 1
        Width = 197
        Height = 35
        Align = alClient
        Caption = 'Portok:'
        ExplicitWidth = 40
        ExplicitHeight = 14
      end
      object cbPortGroups: TComboBox
        Left = 1
        Top = 36
        Width = 197
        Height = 22
        Align = alBottom
        ItemHeight = 14
        TabOrder = 0
        OnChange = cbPortGroupsChange
      end
    end
  end
  object pnlBtns: TPanel
    Left = 0
    Top = 400
    Width = 821
    Height = 44
    Align = alBottom
    TabOrder = 1
    object btnInfoChange: TSpeedButton
      Left = 82
      Top = 1
      Width = 138
      Height = 42
      Align = alLeft
      AllowAllUp = True
      GroupIndex = 1
      Caption = 'Inf'#243' m'#243'dos'#237't'#225's'
      OnClick = btnInfoChangeClick
    end
    object btnAssign: TButton
      Left = 1
      Top = 1
      Width = 81
      Height = 42
      Align = alLeft
      Caption = 'T'#225'rs'#237't'#225's'
      TabOrder = 0
      OnClick = btnAssignClick
    end
    object btnWriteFile: TButton
      Left = 628
      Top = 1
      Width = 152
      Height = 42
      Align = alRight
      Caption = 'Ment'#233's'
      Enabled = False
      TabOrder = 1
      OnClick = btnWriteFileClick
      ExplicitLeft = 668
    end
    object btnReadFromFile: TButton
      Left = 476
      Top = 1
      Width = 152
      Height = 42
      Align = alRight
      Caption = 'Olvas'#225's'
      TabOrder = 2
      OnClick = btnReadFromFileClick
      ExplicitLeft = 516
    end
    object btnDeAssign: TButton
      Left = 324
      Top = 1
      Width = 152
      Height = 42
      Align = alRight
      Caption = 'T'#225'rs'#237't'#225's t'#246'rl'#233'se'
      TabOrder = 3
      OnClick = btnDeAssignClick
      ExplicitLeft = 372
      ExplicitTop = -3
    end
    object btnFileInfo: TButton
      Left = 780
      Top = 1
      Width = 40
      Height = 42
      Align = alRight
      Caption = '?'
      Enabled = False
      TabOrder = 4
      OnClick = btnFileInfoClick
      ExplicitLeft = 745
    end
  end
  object pnlStatus: TPanel
    Left = 0
    Top = 444
    Width = 821
    Height = 21
    Align = alBottom
    TabOrder = 2
    object lbllblSatus: TLabel
      Left = 1
      Top = 1
      Width = 819
      Height = 19
      Align = alClient
      Caption = 'lbllblSatus'
      ExplicitWidth = 52
      ExplicitHeight = 14
    end
  end
  object pnlDevPort: TPanel
    Left = 0
    Top = 61
    Width = 199
    Height = 339
    Align = alLeft
    TabOrder = 3
    object Label1: TLabel
      Left = 1
      Top = 1
      Width = 197
      Height = 14
      Align = alTop
      Alignment = taCenter
      Caption = 'lbl dev IOs'
      ExplicitWidth = 57
    end
    object listDevPorts: TListBox
      Left = 1
      Top = 15
      Width = 197
      Height = 227
      Align = alClient
      ItemHeight = 14
      TabOrder = 0
      OnClick = listDevPortsClick
    end
    object memoPortInfo: TMemo
      Left = 1
      Top = 242
      Width = 197
      Height = 96
      Align = alBottom
      BorderStyle = bsNone
      Color = clMenu
      ReadOnly = True
      TabOrder = 1
    end
  end
  object pnlLeft: TPanel
    Left = 199
    Top = 61
    Width = 199
    Height = 339
    Align = alLeft
    TabOrder = 4
    object lbl1: TLabel
      Left = 1
      Top = 1
      Width = 197
      Height = 14
      Align = alTop
      Alignment = taCenter
      Caption = 'METRIX v'#225'ltoz'#243'k'
      ExplicitWidth = 90
    end
    object listPlcVariables: TListBox
      Left = 1
      Top = 15
      Width = 197
      Height = 227
      Align = alClient
      ItemHeight = 14
      TabOrder = 0
      OnClick = listPlcVariablesClick
    end
    object memoVarInfo: TMemo
      Left = 1
      Top = 242
      Width = 197
      Height = 96
      Align = alBottom
      BorderStyle = bsNone
      Color = clMenu
      ReadOnly = True
      TabOrder = 1
    end
  end
  object pnlRight: TPanel
    Left = 398
    Top = 61
    Width = 423
    Height = 339
    Align = alClient
    TabOrder = 5
    object lbl2: TLabel
      Left = 1
      Top = 1
      Width = 421
      Height = 14
      Align = alTop
      Caption = 'T'#225'rs'#237'tott v'#225'ltoz'#243'k'
      ExplicitWidth = 95
    end
    object strGrid: TJvStringGrid
      Left = 1
      Top = 15
      Width = 421
      Height = 323
      Align = alClient
      FixedCols = 0
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSizing, goColSizing, goRowSelect]
      TabOrder = 0
      Alignment = taLeftJustify
      FixedFont.Charset = DEFAULT_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -11
      FixedFont.Name = 'Tahoma'
      FixedFont.Style = []
    end
  end
  object tmrUIControl: TTimer
    Interval = 50
    OnTimer = tmrUIControlTimer
    Left = 680
    Top = 296
  end
end
