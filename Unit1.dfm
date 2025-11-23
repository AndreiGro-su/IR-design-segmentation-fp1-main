object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Pole-Zero Signal Analyzer'
  ClientHeight = 750
  ClientWidth = 1284
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Label4: TLabel
    Left = 914
    Top = 424
    Width = 100
    Height = 13
    Caption = 'Magnitude Response'
  end
  object PageControl1: TPageControl
    Left = 8
    Top = 8
    Width = 1273
    Height = 734
    ActivePage = TabSheet2
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Filtering'
      object GroupBox2: TGroupBox
        Left = 159
        Top = 3
        Width = 1103
        Height = 700
        Caption = 'GroupBox2'
        TabOrder = 0
        object Chart4: TChart
          Left = 303
          Top = 318
          Width = 395
          Height = 371
          Legend.Visible = False
          Title.Text.Strings = (
            'Filter Frequency Response')
          View3D = False
          TabOrder = 0
          DefaultCanvas = 'TGDIPlusCanvas'
          ColorPaletteIndex = 13
          object Series9: TLineSeries
            HoverElement = [heCurrent]
            Brush.BackColor = clDefault
            LinePen.Color = clMaroon
            Pointer.InflateMargins = True
            Pointer.Style = psRectangle
            XValues.Name = 'X'
            XValues.Order = loNone
            YValues.Name = 'Y'
            YValues.Order = loNone
          end
        end
        object GroupBox4: TGroupBox
          Left = 16
          Top = 21
          Width = 265
          Height = 452
          Caption = 'GroupBox4'
          TabOrder = 1
          object Chart1: TChart
            Left = 18
            Top = 35
            Width = 231
            Height = 210
            Legend.Visible = False
            Title.Text.Strings = (
              'TChart')
            Title.Visible = False
            View3D = False
            TabOrder = 0
            DefaultCanvas = 'TGDIPlusCanvas'
            ColorPaletteIndex = 13
            object Series1: TLineSeries
              HoverElement = [heCurrent]
              Gradient.Direction = gdBottomTop
              Gradient.EndColor = clWhite
              Gradient.MidColor = clSilver
              Gradient.StartColor = clGray
              Gradient.Visible = True
              Brush.BackColor = clDefault
              Brush.Gradient.Direction = gdBottomTop
              Brush.Gradient.EndColor = clWhite
              Brush.Gradient.MidColor = clSilver
              Brush.Gradient.StartColor = clGray
              Brush.Gradient.Visible = True
              LinePen.Color = clBlue
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object Series2: TLineSeries
              HoverElement = [heCurrent]
              Gradient.Direction = gdBottomTop
              Gradient.EndColor = clWhite
              Gradient.MidColor = clSilver
              Gradient.StartColor = clGray
              Gradient.Visible = True
              Brush.BackColor = clDefault
              Brush.Gradient.Direction = gdBottomTop
              Brush.Gradient.EndColor = clWhite
              Brush.Gradient.MidColor = clSilver
              Brush.Gradient.StartColor = clGray
              Brush.Gradient.Visible = True
              LinePen.Color = clBlue
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object Series3: TPointSeries
              HoverElement = [heCurrent]
              ClickableLine = False
              Pointer.Brush.Color = clRed
              Pointer.InflateMargins = True
              Pointer.Style = psDiagCross
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object Series4: TPointSeries
              HoverElement = [heCurrent]
              ClickableLine = False
              Pointer.Brush.Color = clRed
              Pointer.InflateMargins = True
              Pointer.Style = psDiagCross
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object Series5: TPointSeries
              HoverElement = [heCurrent]
              ClickableLine = False
              Pointer.Brush.Color = clGreen
              Pointer.InflateMargins = True
              Pointer.Style = psCircle
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object Series6: TPointSeries
              HoverElement = [heCurrent]
              ClickableLine = False
              Pointer.Brush.Color = clGreen
              Pointer.InflateMargins = True
              Pointer.Style = psCircle
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object Series11: TLineSeries
              HoverElement = [heCurrent]
              Brush.BackColor = clDefault
              LinePen.Color = clGray
              LinePen.Style = psDot
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object Series12: TLineSeries
              HoverElement = [heCurrent]
              Brush.BackColor = clDefault
              LinePen.Color = clGray
              LinePen.Style = psDot
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
          end
          object GroupBox1: TGroupBox
            Left = 18
            Top = 340
            Width = 231
            Height = 97
            Caption = 'Filter Type (Zeros)'
            TabOrder = 1
            object RadioButton1: TRadioButton
              Left = 16
              Top = 24
              Width = 113
              Height = 17
              Caption = 'Low Pass'
              Checked = True
              TabOrder = 0
              TabStop = True
              OnClick = RadioButton1Click
            end
            object RadioButton2: TRadioButton
              Left = 16
              Top = 57
              Width = 113
              Height = 17
              Caption = 'High Pass'
              TabOrder = 1
              OnClick = RadioButton1Click
            end
            object RadioButton3: TRadioButton
              Left = 104
              Top = 56
              Width = 113
              Height = 17
              Caption = 'Band Pass'
              TabOrder = 2
              OnClick = RadioButton1Click
            end
            object RadioButton4: TRadioButton
              Left = 104
              Top = 24
              Width = 113
              Height = 17
              Caption = 'Band Stop (Notch)'
              TabOrder = 3
              OnClick = RadioButton1Click
            end
          end
          object ScrollBar1: TScrollBar
            Left = 18
            Top = 317
            Width = 231
            Height = 17
            Max = 999
            PageSize = 0
            Position = 900
            TabOrder = 2
            OnChange = ScrollBar1Change
          end
          object ScrollBar2: TScrollBar
            Left = 18
            Top = 294
            Width = 231
            Height = 17
            Max = 180
            PageSize = 0
            Position = 45
            TabOrder = 3
            OnChange = ScrollBar2Change
          end
          object StaticText1: TStaticText
            Left = 18
            Top = 274
            Width = 74
            Height = 17
            Caption = 'Pole Radius (r)'
            TabOrder = 4
          end
          object StaticText2: TStaticText
            Left = 212
            Top = 274
            Width = 32
            Height = 17
            Caption = '0.900'
            TabOrder = 5
          end
          object StaticText3: TStaticText
            Left = 18
            Top = 251
            Width = 71
            Height = 17
            Caption = 'Pole Angle ('#952')'
            TabOrder = 6
          end
          object StaticText4: TStaticText
            Left = 218
            Top = 251
            Width = 26
            Height = 17
            Caption = '45.0'
            TabOrder = 7
          end
        end
        object GroupBox5: TGroupBox
          Left = 287
          Top = 21
          Width = 802
          Height = 291
          Caption = 'GroupBox5'
          TabOrder = 2
          object Chart3: TChart
            Left = 16
            Top = 16
            Width = 777
            Height = 272
            Legend.CheckBoxes = True
            Title.Text.Strings = (
              'Input vs Filtered signal')
            View3D = False
            TabOrder = 0
            DefaultCanvas = 'TGDIPlusCanvas'
            ColorPaletteIndex = 13
            object FilteredSeries: TLineSeries
              HoverElement = [heCurrent]
              Brush.BackColor = clDefault
              LinePen.Color = clBlue
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object InputSeries: TLineSeries
              HoverElement = [heCurrent]
              Brush.BackColor = clDefault
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loAscending
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
          end
        end
        object Chart2: TChart
          Left = 704
          Top = 318
          Width = 385
          Height = 371
          Legend.Visible = False
          Title.Text.Strings = (
            'Input Signal')
          View3D = False
          TabOrder = 3
          DefaultCanvas = 'TGDIPlusCanvas'
          ColorPaletteIndex = 13
          object Series7: TLineSeries
            HoverElement = [heCurrent]
            Brush.BackColor = clDefault
            LinePen.Color = clGreen
            Pointer.InflateMargins = True
            Pointer.Style = psRectangle
            XValues.Name = 'X'
            XValues.Order = loNone
            YValues.Name = 'Y'
            YValues.Order = loNone
          end
        end
      end
      object GroupBox3: TGroupBox
        Left = 3
        Top = 3
        Width = 150
        Height = 141
        Caption = 'GroupBox3'
        TabOrder = 1
        object Label1: TLabel
          Left = 18
          Top = 21
          Width = 96
          Height = 13
          Caption = 'Sampling Frequency'
        end
        object Button1: TButton
          Left = 18
          Top = 67
          Width = 121
          Height = 25
          Caption = 'Load ECG Data'
          TabOrder = 0
          OnClick = Button1Click
        end
        object Button2: TButton
          Left = 18
          Top = 98
          Width = 121
          Height = 25
          Caption = 'Save Filtered'
          TabOrder = 1
          OnClick = Button2Click
        end
        object Edit7: TEdit
          Left = 18
          Top = 40
          Width = 121
          Height = 21
          TabOrder = 2
          Text = '250'
          OnChange = Edit7Change
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Post Processing'
      ImageIndex = 1
      object GroupBox6: TGroupBox
        Left = 3
        Top = 0
        Width = 1256
        Height = 694
        Caption = 'ECG Feature Extraction'
        TabOrder = 0
        object Label2: TLabel
          Left = 12
          Top = 134
          Width = 21
          Height = 16
          Caption = 'HR:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object HR_Label: TLabel
          Left = 12
          Top = 156
          Width = 55
          Height = 19
          Caption = '-- BPM'
          Color = clBackground
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
        end
        object Label3: TLabel
          Left = 12
          Top = 189
          Width = 97
          Height = 16
          Caption = 'R-R Interval avg:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object RR_Label: TLabel
          Left = 12
          Top = 211
          Width = 42
          Height = 19
          Caption = '-- ms'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object GroupBox7: TGroupBox
          Left = 200
          Top = 3
          Width = 1053
          Height = 688
          Caption = 'GroupBox7'
          TabOrder = 0
          object QRSChart: TChart
            Left = 15
            Top = 20
            Width = 1035
            Height = 249
            Legend.CheckBoxes = True
            Title.Text.Strings = (
              'Detected ECG Features')
            View3D = False
            TabOrder = 0
            DefaultCanvas = 'TGDIPlusCanvas'
            ColorPaletteIndex = 13
            object ChartSeries_FilteredECG: TLineSeries
              HoverElement = [heCurrent]
              Title = 'Filtered'
              Brush.BackColor = clDefault
              LinePen.Color = clGray
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object ChartSeries_Integral: TLineSeries
              HoverElement = [heCurrent]
              Title = 'Envelope'
              Brush.BackColor = clDefault
              LinePen.Color = 16750848
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object ChartSeries_QRS: TPointSeries
              HoverElement = [heCurrent]
              Title = 'R peak'
              ClickableLine = False
              Pointer.Brush.Color = clRed
              Pointer.InflateMargins = True
              Pointer.Style = psCircle
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object ChartSeries_P: TPointSeries
              HoverElement = [heCurrent]
              Title = 'P wave'
              ClickableLine = False
              Pointer.Brush.Color = clGreen
              Pointer.HorizSize = 3
              Pointer.InflateMargins = True
              Pointer.Style = psTriangle
              Pointer.VertSize = 3
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object ChartSeries_T: TPointSeries
              HoverElement = [heCurrent]
              Title = 'T wave'
              ClickableLine = False
              Pointer.Brush.Color = clBlue
              Pointer.HorizSize = 3
              Pointer.InflateMargins = True
              Pointer.Style = psDownTriangle
              Pointer.VertSize = 3
              XValues.Name = 'X'
              XValues.Order = loNone
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
          end
          object Chart5: TChart
            Left = 15
            Top = 275
            Width = 515
            Height = 270
            Title.Text.Strings = (
              'FFT of Segments')
            View3D = False
            TabOrder = 1
            DefaultCanvas = 'TGDIPlusCanvas'
            ColorPaletteIndex = 13
            object Series10: TLineSeries
              HoverElement = [heCurrent]
              Brush.BackColor = clDefault
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loAscending
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object Series13: TLineSeries
              HoverElement = [heCurrent]
              Brush.BackColor = clDefault
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loAscending
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object Series14: TLineSeries
              HoverElement = [heCurrent]
              Brush.BackColor = clDefault
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loAscending
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
          end
          object Chart6: TChart
            Left = 536
            Top = 275
            Width = 514
            Height = 270
            Title.Text.Strings = (
              'Two Segmented Waves')
            View3D = False
            TabOrder = 2
            DefaultCanvas = 'TGDIPlusCanvas'
            ColorPaletteIndex = 13
            object LineSeries1: TLineSeries
              HoverElement = [heCurrent]
              Title = 'T Wave'
              Brush.BackColor = clDefault
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loAscending
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object LineSeries2: TLineSeries
              HoverElement = [heCurrent]
              Title = 'QRS Wave'
              Brush.BackColor = clDefault
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loAscending
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
            object LineSeries3: TLineSeries
              HoverElement = [heCurrent]
              Title = 'P Wave'
              Brush.BackColor = clDefault
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              XValues.Name = 'X'
              XValues.Order = loAscending
              YValues.Name = 'Y'
              YValues.Order = loNone
            end
          end
        end
        object GroupBox8: TGroupBox
          Left = 9
          Top = 15
          Width = 185
          Height = 105
          Caption = 'GroupBox8'
          TabOrder = 1
          object ProcessButton: TButton
            Left = 11
            Top = 20
            Width = 161
            Height = 21
            Caption = 'Analyze'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            OnClick = ProcessButtonClick
          end
          object Button3: TButton
            Left = 11
            Top = 47
            Width = 162
            Height = 25
            Caption = 'FFT Segment'
            TabOrder = 1
            OnClick = Button3Click
          end
        end
      end
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Data Files (*.dat)|*.dat|All files (*.*)|*.*'
    Left = 296
  end
  object SaveDialog1: TSaveDialog
    Left = 224
  end
end
