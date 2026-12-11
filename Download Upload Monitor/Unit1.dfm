object Form1: TForm1
  Left = 289
  Top = 151
  AlphaBlend = True
  AlphaBlendValue = 230
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Download Upload Monitor'
  ClientHeight = 525
  ClientWidth = 779
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 23
    Top = 397
    Width = 43
    Height = 13
    Caption = 'Adapter :'
  end
  object Label4: TLabel
    Left = 8
    Top = 435
    Width = 58
    Height = 13
    Caption = 'Network Ip :'
  end
  object Label5: TLabel
    Left = 18
    Top = 454
    Width = 48
    Height = 13
    Caption = 'Gateway :'
  end
  object Label6: TLabel
    Left = 30
    Top = 473
    Width = 36
    Height = 13
    Caption = 'DHCP :'
  end
  object Label7: TLabel
    Left = 69
    Top = 397
    Width = 17
    Height = 13
    Caption = 'n/a'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label8: TLabel
    Left = 69
    Top = 435
    Width = 17
    Height = 13
    Caption = 'n/a'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label9: TLabel
    Left = 69
    Top = 454
    Width = 17
    Height = 13
    Caption = 'n/a'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label10: TLabel
    Left = 69
    Top = 473
    Width = 17
    Height = 13
    Caption = 'n/a'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label11: TLabel
    Left = 38
    Top = 416
    Width = 28
    Height = 13
    Caption = 'IPv6 :'
  end
  object Label12: TLabel
    Left = 69
    Top = 416
    Width = 17
    Height = 13
    Caption = 'n/a'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Grp_Interfaces: TGroupBox
    Left = 7
    Top = 7
    Width = 378
    Height = 74
    Caption = 'Network Interface : '
    TabOrder = 0
    object Label1: TLabel
      Left = 40
      Top = 20
      Width = 212
      Height = 13
      Caption = 'Choose an interface to get Traffic information'
    end
    object Image1: TImage
      Left = 13
      Top = 20
      Width = 20
      Height = 17
      Picture.Data = {
        055449636F6E0000010001001010000001002000680400001600000028000000
        1000000020000000010020000000000040040000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000004A1E0B2463361BB75025112900000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        3D10004DCE9F6FFFAB784DFF3F16042400000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000002D00003F
        966B4BFFFFF7C4FF946341FF2F03004300000000000000000000000000000000
        000000000000000000000000000000003C0C00215A2C14A77E553AE88C674AFF
        CAAA87FFFFDCB3FFAF8764FF54270DFE3F1200C9461A08520000000000000000
        000000000000000000000000592B136AA7886AFFD2B699FFE7CAA8FFFDE4BFFF
        FFE9C7FFFFF8D1FFF5D6B3FFD8B893FFAD8964FF5E2F15FF3E1100A100000000
        0000000000000000885E3D74CAB59AFFEDD5B8FFFFEBCCFFF8D6B7FFC0704FFF
        E99563FFDD8D5CFFDFA67BFFFFE7C3FFF4D6B1FFD7B694FF734729FF3C11009A
        0000000060331929CBB8A2FFEED8C1FFFFEFD1FFFFEECFFFFFFFE2FFB48162FF
        790000FF8F2E06FFF7E5C4FFFFEDCBFFFFE7C3FFF5D7B7FFDABD9BFF5B2D14FF
        471B0837AD9177B3E8DBC7FFFFF0D7FFFFECD2FFFFE7CEFFFFFFEDFFCFB295FF
        6F0000FFA45837FFFFFFF0FFFFE7C9FFFFE5C6FFFFEAC9FFFCE3C5FFAD8A6BFF
        3E0F0092CFBFAEFFF8E7D5FFFFF4DFFFFFECD6FFFFECD6FFFFFFF3FFCDAF94FF
        740000FFA55736FFFFFFF1FFFFE8CFFFFFE5CAFFFFEACFFFFFEBD1FFE4CAAFFF
        4B1D07A8CFC2B7FFFDEFE0FFFFF4E3FFFFEFDEFFFFF0DCFFFFFFFFFFD6C1AAFF
        770000FFA65836FFFFFFF8FFFFEDD5FFFFE9D0FFFFECD2FFFFF2D9FFECD7C0FF
        491E09A9D0C7BDFFFDF5E9FFFFF8EBFFFFF2E6FFFFFDEFFFEFE6DAFF8C3D1EFF
        650000FF8C3C23FFFFFFFEFFFFF0DDFFFFEBD6FFFFEED9FFFFFAE5FFF2DEC9FF
        4B1F0A93D9CCBED8F7F4EFFFFFFFF9FFFFF6ECFFFFFFF9FFE6D9C9FFB39382FF
        BAA59AFFC2AEA3FFFFFFF8FFFFF4E3FFFFEEDCFFFFFAEBFFFFFFFCFFE2CAB4FF
        42110036E2C9B254E4E5E5FFFFFFFFFFFFFFFAFFFFFBF3FFFFFFFFFFFFFFFAFF
        F9C8A6FFFFFEEEFFFFFFFFFFFFF5E8FFFFFAEFFFFFFFFFFFFFFFFFFF8A6750AF
        0000000000000000E2DBD3AAEDEDEFFFFFFFFFFFFFFFFFFFFFFFFFFF8E574EFF
        5D0000FF9A4528FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCAB2A0DC00000000
        000000000000000000000000E6DCD391F2F4F5FFFFFFFFFFFFFFFFFFD7CEC9FF
        624144FFC5B5AFFFFFFFFFFFFFFFFFFFFFFFFEFFDCCCBEA40000000000000000
        00000000000000000000000000000000D3CAC226DBCFC395F5F2EEEFFFFFFFFF
        FFFFFFFFFFFFFFFFFBF8F3F3BFAB9D9D7B56402E000000000000000000000000
        00000000FF1F0000FE1F0000FC1F0000E0070000C00300008001000000000000
        00000000000000000000000000000000000000000001000080030000C0070000
        E00F0000}
    end
    object ComboBox1: TComboBox
      Left = 13
      Top = 44
      Width = 351
      Height = 21
      Style = csDropDownList
      DropDownCount = 25
      Font.Charset = SHIFTJIS_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ItemHeight = 13
      ParentFont = False
      TabOrder = 0
      TabStop = False
      OnChange = ComboBox1Change
    end
  end
  object Grp_Info_Interface: TGroupBox
    Left = 7
    Top = 85
    Width = 378
    Height = 105
    Caption = 'Information Interface :'
    TabOrder = 1
    object Panel2: TPanel
      Left = 240
      Top = 25
      Width = 41
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvNone
      Caption = 'MTU :'
      TabOrder = 0
    end
    object Edt_MTU: TEdit
      Left = 287
      Top = 25
      Width = 77
      Height = 21
      TabStop = False
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object Panel3: TPanel
      Left = 36
      Top = 24
      Width = 55
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvNone
      Caption = 'Speed : '
      TabOrder = 2
    end
    object Edt_Speed: TEdit
      Left = 94
      Top = 24
      Width = 123
      Height = 21
      TabStop = False
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object Panel4: TPanel
      Left = 14
      Top = 47
      Width = 77
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvNone
      Caption = 'MAC address : '
      TabOrder = 4
    end
    object Edt_MAC: TEdit
      Left = 94
      Top = 48
      Width = 123
      Height = 21
      TabStop = False
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object Panel5: TPanel
      Left = 14
      Top = 72
      Width = 74
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvNone
      Caption = 'Data received :'
      TabOrder = 6
    end
    object Edt_received: TEdit
      Left = 94
      Top = 72
      Width = 123
      Height = 21
      TabStop = False
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object Panel6: TPanel
      Left = 223
      Top = 52
      Width = 58
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvNone
      Caption = 'Data send :'
      TabOrder = 8
    end
    object Edt_Envoye: TEdit
      Left = 287
      Top = 52
      Width = 77
      Height = 21
      TabStop = False
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 196
    Width = 377
    Height = 93
    Caption = 'Transfer Rate : '
    TabOrder = 2
    object Graph_Download: TChart
      Left = 3
      Top = 15
      Width = 175
      Height = 42
      AllowPanning = pmNone
      BackWall.Brush.Color = clWhite
      BackWall.Brush.Style = bsClear
      MarginBottom = 2
      MarginLeft = 1
      MarginRight = 2
      Title.Font.Charset = DEFAULT_CHARSET
      Title.Font.Color = clBlue
      Title.Font.Height = -11
      Title.Font.Name = 'Arial'
      Title.Font.Style = [fsUnderline]
      Title.Text.Strings = (
        'Dowload')
      BottomAxis.Automatic = False
      BottomAxis.AutomaticMaximum = False
      BottomAxis.AutomaticMinimum = False
      BottomAxis.ExactDateTime = False
      BottomAxis.Increment = 1.000000000000000000
      BottomAxis.Labels = False
      BottomAxis.Maximum = 60.000000000000000000
      LeftAxis.Automatic = False
      LeftAxis.AutomaticMinimum = False
      LeftAxis.ExactDateTime = False
      LeftAxis.Increment = 1.000000000000000000
      LeftAxis.Labels = False
      LeftAxis.LabelStyle = talValue
      Legend.Visible = False
      RightAxis.Visible = False
      TopAxis.Visible = False
      View3D = False
      BevelOuter = bvNone
      TabOrder = 0
      object Series1: TLineSeries
        Marks.ArrowLength = 8
        Marks.Visible = False
        SeriesColor = 4227072
        ShowInLegend = False
        Pointer.InflateMargins = True
        Pointer.Style = psRectangle
        Pointer.Visible = False
        XValues.DateTime = False
        XValues.Name = 'X '
        XValues.Multiplier = 1.000000000000000000
        XValues.Order = loAscending
        YValues.DateTime = False
        YValues.Name = 'Y '
        YValues.Multiplier = 1.000000000000000000
        YValues.Order = loNone
      end
    end
    object Graph_Upload: TChart
      Left = 192
      Top = 15
      Width = 175
      Height = 42
      AllowPanning = pmNone
      BackWall.Brush.Color = clWhite
      BackWall.Brush.Style = bsClear
      MarginBottom = 2
      MarginLeft = 1
      MarginRight = 2
      Title.Font.Charset = DEFAULT_CHARSET
      Title.Font.Color = clBlue
      Title.Font.Height = -11
      Title.Font.Name = 'Arial'
      Title.Font.Style = [fsUnderline]
      Title.Text.Strings = (
        'Upload')
      BottomAxis.Automatic = False
      BottomAxis.AutomaticMaximum = False
      BottomAxis.AutomaticMinimum = False
      BottomAxis.ExactDateTime = False
      BottomAxis.Increment = 1.000000000000000000
      BottomAxis.Labels = False
      BottomAxis.Maximum = 60.000000000000000000
      DepthAxis.TitleSize = 5
      LeftAxis.Automatic = False
      LeftAxis.AutomaticMinimum = False
      LeftAxis.ExactDateTime = False
      LeftAxis.Increment = 1.000000000000000000
      LeftAxis.Labels = False
      LeftAxis.LabelStyle = talValue
      Legend.Visible = False
      RightAxis.Visible = False
      TopAxis.Visible = False
      View3D = False
      BevelOuter = bvNone
      TabOrder = 1
      object Series2: TLineSeries
        Marks.ArrowLength = 8
        Marks.Visible = False
        SeriesColor = clRed
        ShowInLegend = False
        Pointer.InflateMargins = True
        Pointer.Style = psRectangle
        Pointer.Visible = False
        XValues.DateTime = False
        XValues.Name = 'X '
        XValues.Multiplier = 1.000000000000000000
        XValues.Order = loAscending
        YValues.DateTime = False
        YValues.Name = 'Y '
        YValues.Multiplier = 1.000000000000000000
        YValues.Order = loNone
      end
    end
    object Progress_Download: TProgressBar
      Left = 9
      Top = 60
      Width = 100
      Height = 12
      TabOrder = 2
    end
    object Progress_Upload: TProgressBar
      Left = 198
      Top = 62
      Width = 100
      Height = 12
      TabOrder = 3
    end
    object Pnl_Tx_Download: TPanel
      Left = 121
      Top = 56
      Width = 65
      Height = 17
      Alignment = taLeftJustify
      BevelOuter = bvNone
      Caption = '0 bytes/s'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object Pnl_Tx_Upload: TPanel
      Left = 308
      Top = 59
      Width = 65
      Height = 17
      Alignment = taLeftJustify
      BevelOuter = bvNone
      Caption = '0 bytes/s'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 506
    Width = 779
    Height = 19
    Panels = <
      item
        Text = 'User :'
        Width = 35
      end
      item
        Width = 90
      end
      item
        Text = 'Ip :'
        Width = 25
      end
      item
        Text = 'n/a'
        Width = 100
      end
      item
        Text = 'Mask :'
        Width = 40
      end
      item
        Width = 50
      end>
  end
  object Button1: TButton
    Left = 303
    Top = 468
    Width = 75
    Height = 25
    Caption = 'Start'
    TabOrder = 4
    TabStop = False
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 223
    Top = 468
    Width = 75
    Height = 25
    Caption = 'Stop'
    Enabled = False
    TabOrder = 5
    TabStop = False
    OnClick = Button2Click
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 300
    Width = 377
    Height = 82
    Caption = ' Options '
    TabOrder = 6
    object Label13: TLabel
      Left = 187
      Top = 23
      Width = 34
      Height = 13
      Caption = 'Down :'
    end
    object Label14: TLabel
      Left = 287
      Top = 22
      Width = 20
      Height = 13
      Caption = 'Up :'
    end
    object Label3: TLabel
      Left = 323
      Top = 54
      Width = 40
      Height = 13
      Caption = '100 (ms)'
    end
    object Label25: TLabel
      Left = 88
      Top = 54
      Width = 41
      Height = 13
      Caption = 'Interval :'
    end
    object CheckBox1: TCheckBox
      Left = 16
      Top = 21
      Width = 68
      Height = 17
      TabStop = False
      Caption = '3D-Graph'
      TabOrder = 0
      OnClick = CheckBox1Click
    end
    object CheckBox2: TCheckBox
      Left = 90
      Top = 21
      Width = 65
      Height = 17
      TabStop = False
      Caption = 'Stay Top'
      TabOrder = 1
      OnClick = CheckBox2Click
    end
    object SpinEdit1: TSpinEdit
      Left = 227
      Top = 19
      Width = 50
      Height = 22
      TabStop = False
      MaxValue = 1100
      MinValue = 0
      TabOrder = 2
      Value = 100
      OnChange = SpinEdit1Change
    end
    object SpinEdit2: TSpinEdit
      Left = 313
      Top = 19
      Width = 50
      Height = 22
      TabStop = False
      MaxValue = 1100
      MinValue = 0
      TabOrder = 3
      Value = 100
      OnChange = SpinEdit2Change
    end
    object ScrollBar1: TScrollBar
      Left = 136
      Top = 57
      Width = 180
      Height = 9
      Ctl3D = True
      Max = 1000
      Min = 1
      PageSize = 0
      ParentCtl3D = False
      Position = 100
      TabOrder = 4
      TabStop = False
      OnChange = ScrollBar1Change
    end
    object CheckBox3: TCheckBox
      Left = 16
      Top = 53
      Width = 36
      Height = 17
      TabStop = False
      Caption = 'Trz'
      Checked = True
      State = cbChecked
      TabOrder = 5
      OnClick = CheckBox3Click
    end
  end
  object Memo1: TMemo
    Left = 398
    Top = 459
    Width = 72
    Height = 31
    TabStop = False
    ReadOnly = True
    ScrollBars = ssBoth
    TabOrder = 7
    Visible = False
  end
  object GroupBox4: TGroupBox
    Left = 392
    Top = 8
    Width = 377
    Height = 373
    Caption = ' Speed test '
    TabOrder = 8
    object Gauge1: TGauge
      Left = 88
      Top = 288
      Width = 249
      Height = 17
      BackColor = clBtnFace
      Color = clWhite
      ForeColor = clGreen
      ParentColor = False
      Progress = 0
    end
    object Label16: TLabel
      Left = 88
      Top = 242
      Width = 156
      Height = 13
      Caption = 'start download for measurement..'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 56
      Top = 43
      Width = 28
      Height = 13
      Caption = 'URL :'
    end
    object Label18: TLabel
      Left = 56
      Top = 74
      Width = 28
      Height = 13
      Caption = 'Path :'
    end
    object Label19: TLabel
      Left = 56
      Top = 107
      Width = 26
      Height = 13
      Caption = 'Size :'
    end
    object Label20: TLabel
      Left = 45
      Top = 289
      Width = 36
      Height = 13
      Caption = 'Status :'
    end
    object Label21: TLabel
      Left = 46
      Top = 140
      Width = 37
      Height = 13
      Caption = 'Speed :'
    end
    object Label22: TLabel
      Left = 36
      Top = 242
      Width = 47
      Height = 13
      Caption = 'Progress :'
    end
    object Label15: TLabel
      Left = 29
      Top = 192
      Width = 54
      Height = 13
      Caption = 'Download :'
    end
    object Label23: TLabel
      Left = 88
      Top = 192
      Width = 44
      Height = 13
      Caption = '0 bytes/s'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label24: TLabel
      Left = 54
      Top = 166
      Width = 29
      Height = 13
      Caption = 'Time :'
    end
    object Label26: TLabel
      Left = 42
      Top = 216
      Width = 40
      Height = 13
      Caption = 'Upload :'
    end
    object Label27: TLabel
      Left = 88
      Top = 216
      Width = 44
      Height = 13
      Caption = '0 bytes/s'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Edit1: TEdit
      Left = 88
      Top = 40
      Width = 249
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = 'http://ipv4.download.thinkbroadband.com/50MB.zip'
    end
    object Edit2: TEdit
      Left = 88
      Top = 72
      Width = 249
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Text = 'c:\temp.zip'
    end
    object ComboBox2: TComboBox
      Left = 88
      Top = 104
      Width = 185
      Height = 21
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 13
      ItemIndex = 3
      ParentFont = False
      TabOrder = 2
      TabStop = False
      Text = '50 MB'
      OnChange = ComboBox2Change
      Items.Strings = (
        '5 MB'
        '10 MB'
        '20 MB'
        '50 MB'
        '100 MB'
        '200 MB'
        '512 MB'
        '1 GB'
        '2 GB'
        '5 GB')
    end
    object Button3: TButton
      Left = 304
      Top = 328
      Width = 58
      Height = 25
      Caption = 'Download'
      TabOrder = 3
      TabStop = False
      OnClick = Button3Click
    end
    object Button4: TButton
      Left = 240
      Top = 328
      Width = 58
      Height = 25
      Caption = 'Cancel'
      TabOrder = 4
      TabStop = False
      OnClick = Button4Click
    end
    object Button5: TButton
      Left = 340
      Top = 72
      Width = 22
      Height = 22
      Caption = '...'
      TabOrder = 5
      TabStop = False
      OnClick = Button5Click
    end
    object Panel1: TPanel
      Left = 88
      Top = 139
      Width = 153
      Height = 17
      Alignment = taLeftJustify
      BevelOuter = bvNone
      Caption = '0 bit/s'
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 6
    end
    object Panel7: TPanel
      Left = 88
      Top = 165
      Width = 89
      Height = 17
      Alignment = taLeftJustify
      BevelOuter = bvNone
      Caption = '00:00:00'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
  end
  object Button6: TButton
    Left = 304
    Top = 392
    Width = 75
    Height = 25
    Caption = '<< Speed'
    TabOrder = 9
    TabStop = False
    OnClick = Button6Click
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 100
    OnTimer = Timer1Timer
    Left = 301
    Top = 21
  end
  object SaveDialog1: TSaveDialog
    Left = 272
    Top = 21
  end
  object Timer2: TTimer
    Enabled = False
    OnTimer = Timer2Timer
    Left = 335
    Top = 21
  end
end
