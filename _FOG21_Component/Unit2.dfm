object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 776
  ClientWidth = 1252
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
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 1252
    Height = 776
    ActivePage = TabSheet2
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Fogm'#233'r'#233's'
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1244
        Height = 748
        Align = alClient
        Color = clMoneyGreen
        ParentBackground = False
        TabOrder = 0
        object lblLastMAx: TLabel
          Left = 3
          Top = 64
          Width = 260
          Height = 78
          Alignment = taRightJustify
          AutoSize = False
          Caption = '0000'
          Color = clGray
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clYellow
          Font.Height = -53
          Font.Name = 'Siemens'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object btnFStart: TButton
          Left = 376
          Top = 80
          Width = 75
          Height = 25
          Caption = 'FogStart'
          TabOrder = 0
          OnClick = btnFStartClick
        end
        object btnFStop: TButton
          Left = 481
          Top = 80
          Width = 75
          Height = 25
          Caption = 'FogStop'
          TabOrder = 1
          OnClick = btnFStopClick
        end
        object GroupBox2: TGroupBox
          Left = 668
          Top = 120
          Width = 285
          Height = 217
          Caption = 'Port setup'
          Color = clMoneyGreen
          ParentBackground = False
          ParentColor = False
          TabOrder = 2
          object Label27: TLabel
            Left = 157
            Top = 68
            Width = 57
            Height = 13
            Caption = 'COM portok'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object LabelBaudrate: TLabel
            Left = 26
            Top = 67
            Width = 48
            Height = 13
            Caption = 'Baudrate:'
          end
          object LabelDevName: TLabel
            Left = 26
            Top = 21
            Width = 63
            Height = 13
            Caption = 'DeviceName:'
          end
          object Button6: TButton
            Left = 154
            Top = 40
            Width = 83
            Height = 25
            Caption = 'COMport friss'#237't'
            TabOrder = 0
            OnClick = Button6Click
          end
          object ButtonClose: TButton
            Left = 26
            Top = 152
            Width = 113
            Height = 25
            Caption = 'Close: COM1'
            TabOrder = 1
            OnClick = ButtonCloseClick
          end
          object ComboBaudrate: TComboBox
            Left = 26
            Top = 81
            Width = 117
            Height = 23
            Style = csDropDownList
            Enabled = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Fixedsys'
            Font.Style = []
            ItemHeight = 15
            ItemIndex = 12
            ParentFont = False
            TabOrder = 2
            Text = 'cbr115200'
            Items.Strings = (
              'cbr110'
              'cbr300'
              'cbr600'
              'cbr1200'
              'cbr2400'
              'cbr4800'
              'cbr9600'
              'cbr14400'
              'cbr19200'
              'cbr38400'
              'cbr56000'
              'cbr57600'
              'cbr115200'
              'cbr128000'
              'cbr256000')
          end
          object EditDevName: TComboBox
            Left = 26
            Top = 40
            Width = 113
            Height = 21
            Color = clYellow
            ItemHeight = 13
            TabOrder = 3
            Items.Strings = (
              'COM?')
          end
          object ListBox1: TListBox
            Left = 155
            Top = 70
            Width = 82
            Height = 107
            Color = clCream
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 13
            Items.Strings = (
              '-')
            ParentFont = False
            Sorted = True
            TabOrder = 4
          end
          object ButtonOpen: TButton
            Left = 27
            Top = 121
            Width = 110
            Height = 25
            Caption = 'Open: COM1'
            TabOrder = 5
            OnClick = ButtonOpenClick
          end
          object FOGPanel: TPanel
            Left = 154
            Top = 16
            Width = 83
            Height = 18
            Caption = 'Port'
            Color = clYellow
            ParentBackground = False
            TabOrder = 6
          end
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Setup'
      ImageIndex = 1
      inline FOG21_1: TFOG21
        Left = 0
        Top = 0
        Width = 1244
        Height = 748
        Align = alClient
        Color = clMoneyGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1244
        ExplicitHeight = 748
        inherited PageControl1: TPageControl
          Width = 1244
          Height = 729
          ExplicitWidth = 1244
          ExplicitHeight = 729
          inherited TabSheet1: TTabSheet
            ExplicitWidth = 1236
            ExplicitHeight = 701
            inherited pnT: TPanel
              Width = 1236
              Height = 701
              ExplicitWidth = 1236
              ExplicitHeight = 701
              DesignSize = (
                1236
                701)
              inherited PG: TImage
                Left = 510
                ExplicitLeft = 510
              end
              inherited lblTime: TLabel
                Left = 511
                ExplicitLeft = 511
              end
            end
          end
          inherited TabSheet2: TTabSheet
            Caption = 'FogSzenzor Setup'
            ExplicitWidth = 443
            ExplicitHeight = 257
            inherited pnS: TPanel
              Width = 1236
              Height = 701
            end
          end
        end
        inherited SBar: TStatusBar
          Top = 729
          Width = 1244
          ExplicitTop = 729
          ExplicitWidth = 1244
        end
      end
      object YScale: TScrollBar
        Left = 482
        Top = 84
        Width = 17
        Height = 416
        Kind = sbVertical
        Max = 1000
        Min = 1
        PageSize = 0
        Position = 500
        TabOrder = 1
      end
    end
  end
  object VrTimer1: TVrTimer
    Interval = 50
    TimerType = ttSystem
    Priority = tpTimeCritical
    OnTimer = VrTimer1Timer
    Left = 864
    Top = 88
  end
end
