unit Unit1;

interface

uses
  Math, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VclTee.TeeGDIPlus, Vcl.StdCtrls,
  VCLTee.Series, VCLTee.TeEngine, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart,
  Vcl.ComCtrls;

type
  TForm1 = class(TForm)
    Chart1: TChart;
    Series1: TLineSeries;
    Series2: TLineSeries;
    Series3: TPointSeries;
    Series4: TPointSeries;
    Series5: TPointSeries;
    Series6: TPointSeries;
    ScrollBar1: TScrollBar;
    ScrollBar2: TScrollBar;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    Chart2: TChart;
    Edit7: TEdit;
    Button1: TButton;
    Chart3: TChart;
    Chart4: TChart;
    Series11: TLineSeries;
    Series12: TLineSeries;
    OpenDialog1: TOpenDialog;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    FilteredSeries: TLineSeries;
    Series7: TLineSeries;
    Series9: TLineSeries;
    InputSeries: TLineSeries;
    Button2: TButton;
    SaveDialog1: TSaveDialog;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    GroupBox4: TGroupBox;
    GroupBox5: TGroupBox;
    TabSheet2: TTabSheet;
    GroupBox6: TGroupBox;
    //GroupBox7: TGroupBox; // This might be in your original DFM, if not, remove it.
    ProcessButton: TButton;
    QRSChart: TChart;
    ChartSeries_FilteredECG: TLineSeries;
    ChartSeries_Integral: TLineSeries;
    ChartSeries_QRS: TPointSeries;
    Label2: TLabel;
    HR_Label: TLabel;
    Label3: TLabel;
    RR_Label: TLabel;
    ChartSeries_P: TPointSeries;
    ChartSeries_T: TPointSeries;
    GroupBox7: TGroupBox;
    GroupBox8: TGroupBox;
    Button3: TButton;
    Chart5: TChart;
    Series10: TLineSeries;
    Series13: TLineSeries;
    Series14: TLineSeries;
    Chart6: TChart;
    LineSeries1: TLineSeries;
    LineSeries2: TLineSeries;
    LineSeries3: TLineSeries;
    procedure Lingkaran;
    procedure Pole;
    procedure Zero;
    procedure SinyalOutput;
    procedure RespMag;
    procedure RespFrek;
    procedure ProcessAll;
    procedure ScrollBar1Change(Sender: TObject);
    procedure ScrollBar2Change(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure ProcessButtonClick(Sender: TObject); // New procedure declaration
    procedure AnalyzeFilteredSignal;
    procedure Edit7Change(Sender: TObject); // New procedure declaration

    // ... existing procedures
    procedure SegmentAndAnalyzeWaves;
    procedure Button3Click(Sender: TObject); // New procedure declaration
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  x, y1, y2, y3, y4: array [0..5000] of extended;
  Time, ML2Lead: array[0..5000] of extended;
  r,teta,xp1,yp1,xp11,yp11,xx: extended;
  p: extended;
  ndata: integer;
  fs, i: integer;
   FilteredSignal: array[0..5000] of extended;
  FilteredTime: array[0..5000] of extended;
  HilbertOutput: array[0..5000] of extended; // NEW: To store Hilbert transform result
  Envelope: array[0..5000] of extended;      // RENAMED: from 'Integral'
  QRS_Indices, P_Indices, T_Indices: array[0..100] of Integer;
  QRS_Count, P_Count, T_Count: Integer;
  nFilteredData: integer;

implementation

{$R *.dfm}

procedure TForm1.Button2Click(Sender: TObject);
var
  F: TextFile;
  i: Integer;
  FS_Save: TFormatSettings;
begin
  // First, ensure there is processed data to save.
  if ndata = 0 then
  begin
    ShowMessage('No filtered data available to save. Please load and process a file first.');
    Exit;
  end;

  // Configure and show the save dialog
  SaveDialog1.Filter := 'Data Files (*.dat)|*.dat|All Files (*.*)|*.*';
  SaveDialog1.DefaultExt := 'dat';
  FS_Save := TFormatSettings.Create;
  FS_Save.DecimalSeparator := '.';
  if SaveDialog1.Execute then
  begin
    AssignFile(F, SaveDialog1.FileName);
    Rewrite(F); // Create a new file for writing.

    try

      if RadioButton1.Checked then
      begin
        for i := 0 to ndata - 1 do
          Writeln(F, FloatToStr(Time[i], FS_Save) + #9 + FloatToStr(y1[i], FS_Save));
      end
      else if RadioButton2.Checked then
      begin
        for i := 0 to ndata - 1 do
          Writeln(F, FloatToStr(Time[i], FS_Save) + #9 + FloatToStr(y2[i], FS_Save));
      end
      else if RadioButton3.Checked then
      begin
        for i := 0 to ndata - 1 do
          Writeln(F, FloatToStr(Time[i], FS_Save) + #9 + FloatToStr(y3[i], FS_Save));
      end
      else if RadioButton4.Checked then
      begin
        for i := 0 to ndata - 1 do
          Writeln(F, FloatToStr(Time[i], FS_Save) + #9 + FloatToStr(y4[i], FS_Save));
      end;
    finally
      CloseFile(F);
    end;

    ShowMessage('Filtered data saved successfully.');
  end;
end;
procedure TForm1.Button3Click(Sender: TObject);
begin
     SegmentAndAnalyzeWaves;
end;

procedure TForm1.Edit7Change(Sender: TObject);
begin
fs := StrtoInt(Edit7.Text);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  ndata := 0;
  fs := 250;
  Edit7.Text := IntToStr(fs);

  r := ScrollBar1.Position / 1000;
  teta := ScrollBar2.Position * (pi / 180);
  Lingkaran;
  Pole;
  Zero;
end;

procedure TForm1.ProcessAll;
begin
  if ndata = 0 then exit;

  StaticText2.Caption := FloatToStrF(r, ffFixed, 8, 3);
  StaticText4.Caption := FloatToStrF(ScrollBar2.Position, ffFixed, 8, 1);

  Lingkaran;
  Pole;
  Zero;
  SinyalOutput;
  RespMag;
  RespFrek;
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  F: TextFile;
  i: Integer;
  V5Lead: extended;
  s: string;
begin
  if OpenDialog1.Execute then
  begin
    AssignFile(F, OpenDialog1.Filename);
    Reset(F);
    Readln(F, s); // Skip header 1
    Readln(F, s); // Skip header 2
    i := 0;
    while not Eof(F) and (i < High(Time)) do
    begin
      Readln(F, Time[i], ML2Lead[i]);
      x[i] := ML2Lead[i];
      Inc(i);
    end;
    CloseFile(F);
    ndata := i;

    Series7.Clear;
    for i := 0 to ndata - 1 do
    begin
      Series7.AddXY(Time[i], x[i]);
      InputSeries.AddXY(Time[i], x[i]);
    end;

    fs := StrToIntDef(Edit7.Text, 250);
    ProcessAll;
  end;
end;

procedure TForm1.Lingkaran;
var t: integer;
begin
  Series1.Clear; Series2.Clear;
  for t := -1000 to 1000 do Series1.AddXY(t / 1000, sqrt(1 - power(t / 1000, 2)));
  for t := 1000 downto -1000 do Series2.AddXY(t / 1000, -sqrt(1 - power(t / 1000, 2)));
end;

procedure TForm1.Pole;
begin
  Series3.Clear; Series4.Clear; Series11.Clear; Series12.Clear;
  p := -1;
  r := (ScrollBar1.Position) / 1000;
  teta := (ScrollBar2.Position) * (pi / 180);
  xp1 := r * cos(teta); yp1 := r * sin(teta);
  xp11 := r * cos(-teta); yp11 := r * sin(-teta);
  Series3.AddXY(xp1, yp1);
  Series4.AddXY(xp11, yp11);
  while p <= 1 do
  begin
    Series11.AddXY(0, p); Series12.AddXY(p, 0);
    p := p + 0.01;
  end;
end;

procedure TForm1.Zero;
begin
  Series5.Clear; Series6.Clear;
  if RadioButton1.Checked then begin Series5.AddXY(-1, 0); Series6.AddXY(-1, 0); end
  else if RadioButton2.Checked then begin Series5.AddXY(1, 0); Series6.AddXY(1, 0); end
  else if RadioButton3.Checked then begin Series5.AddXY(1, 0); Series6.AddXY(-1, 0); end
  else if RadioButton4.Checked then begin Series5.AddXY(cos(teta), sin(teta)); Series6.AddXY(cos(-teta), sin(-teta)); end;
end;

procedure TForm1.ScrollBar1Change(Sender: TObject);
begin
  r := ScrollBar1.Position / 1000;
  ProcessAll;
end;

procedure TForm1.ScrollBar2Change(Sender: TObject);
begin
  teta := ScrollBar2.Position * (pi / 180);
  ProcessAll;
end;

procedure TForm1.RadioButton1Click(Sender: TObject);
begin
  ProcessAll;
end;

procedure TForm1.SinyalOutput;
var
  t: Integer;
  a1, a2: extended;
begin
  if ndata < 3 then exit;
  FilteredSeries.Clear;
  r := (ScrollBar1.Position) / 1000;
  teta := (ScrollBar2.Position) * (pi / 180);
  a1 := 2 * r * cos(teta);
  a2 := -sqr(r);

  if RadioButton1.Checked then // Low Pass
  begin
    y1[0] := x[0];
    y1[1] := x[1] + 2 * x[0] + a1 * y1[0];
    for t := 2 to ndata - 1 do y1[t] := x[t] + 2 * x[t-1] + x[t-2] + a1 * y1[t-1] + a2 * y1[t-2];
    for t := 0 to ndata - 1 do FilteredSeries.AddXY(Time[t], y1[t]);
  end
  else if RadioButton2.Checked then // High Pass
  begin
    y2[0] := x[0];
    y2[1] := x[1] - 2 * x[0] + a1 * y2[0];
    for t := 2 to ndata - 1 do y2[t] := x[t] - 2 * x[t-1] + x[t-2] + a1 * y2[t-1] + a2 * y2[t-2];
    for t := 0 to ndata - 1 do FilteredSeries.AddXY(Time[t], y2[t]);
  end
  else if RadioButton3.Checked then // Band Pass
  begin
    y3[0] := x[0];
    y3[1] := x[1] + a1 * y3[0];
    for t := 2 to ndata - 1 do y3[t] := x[t] - x[t-2] + a1 * y3[t-1] + a2 * y3[t-2];
    for t := 0 to ndata - 1 do FilteredSeries.AddXY(Time[t], y3[t]);
  end
  else if RadioButton4.Checked then // Band Stop
  begin
    y4[0] := x[0];
    y4[1] := x[1] - 2 * cos(teta) * x[0] + a1 * y4[0];
    for t := 2 to ndata - 1 do y4[t] := x[t] - 2*cos(teta)*x[t-1] + x[t-2] + a1*y4[t-1] + a2*y4[t-2];
    for t := 0 to ndata - 1 do FilteredSeries.AddXY(Time[t], y4[t]);
  end;
end;

procedure TForm1.RespMag;
var
  i: integer;
  w, num, den, mag: extended;
begin
  Series9.Clear;
  if fs = 0 then exit;
  r := (ScrollBar1.Position) / 1000;
  teta := (ScrollBar2.Position) * (pi / 180);

  for i := 0 to fs div 2 do
  begin
    w := 2 * pi * i / fs;
    den := sqr(cos(2*w) - (2*r*cos(teta)*cos(w)) + sqr(r)) + sqr(sin(2*w) - (2*r*cos(teta)*sin(w)));

    if RadioButton1.Checked then // Low Pass
      num := sqr(cos(2*w) + (2*cos(w)) + 1) + sqr(sin(2*w) + (2*sin(w)))
    else if RadioButton2.Checked then // High Pass
      num := sqr(cos(2*w) - (2*cos(w)) + 1) + sqr(sin(2*w) - (2*sin(w)))
    else if RadioButton3.Checked then // Band Pass
      num := sqr(cos(2*w) - 1) + sqr(sin(2*w))
    else if RadioButton4.Checked then // Band Stop
      num := sqr(cos(2*w) - (2*cos(teta)*cos(w)) + 1) + sqr(sin(2*w) - (2*cos(teta)*sin(w)))
    else
      num := 0;

    if den <> 0 then mag := sqrt(num / den) else mag := 0;
    Series9.AddXY(i, mag); // Plot Magnitude vs Frequency (Hz)
  end;
end;

procedure TForm1.RespFrek;
var
  j: integer;
  w, realnum, imajnum, realden, imajden, phase: extended;
begin
  //Series10.Clear;
  if fs = 0 then exit;
  r := (ScrollBar1.Position) / 1000;
  teta := (ScrollBar2.Position) * (pi / 180);

  for j := 0 to fs div 2 do
  begin
    w := 2 * pi * j / fs;
    realden := cos(2*w) - (2*r*cos(teta)*cos(w)) + sqr(r);
    imajden := sin(2*w) - (2*r*cos(teta)*sin(w));

    if RadioButton1.Checked then // Low Pass
    begin
      realnum := cos(2*w) + (2*cos(w)) + 1;
      imajnum := sin(2*w) + (2*sin(w));
    end
    else if RadioButton2.Checked then // High Pass
    begin
      realnum := cos(2*w) - (2*cos(w)) + 1;
      imajnum := sin(2*w) - (2*sin(w));
    end
    else if RadioButton3.Checked then // Band Pass
    begin
      realnum := cos(2*w) - 1;
      imajnum := sin(2*w);
    end
    else if RadioButton4.Checked then // Band Stop
    begin
      realnum := cos(2*w) - (2*cos(teta)*cos(w)) + 1;
      imajnum := sin(2*w) - (2*cos(teta)*sin(w));
    end
    else
    begin
      realnum := 1;
      imajnum := 0;
    end;

    //phase := (180 / pi) * (arctan2(imajnum, realnum) - arctan2(imajden, realden));
    //Series10.AddXY(j, phase); // Plot Phase vs Frequency (Hz)
  end;
end;
// --- START OF NEW POST-PROCESSING CODE ---

procedure TForm1.ProcessButtonClick(Sender: TObject);
var
  F: TextFile;
  i: Integer;
begin
  // Use the same OpenDialog from the first tab
  if OpenDialog1.Execute then
  begin
    AssignFile(F, OpenDialog1.Filename);
    Reset(F);
    i := 0;

    // Loop to read the data from the file
    // This is the corrected file reading logic.
    // Readln can parse two numbers directly into the variables.
    while not Eof(F) and (i < High(FilteredTime)) do
    begin
      Readln(F, FilteredTime[i], FilteredSignal[i]);
      Inc(i);
    end;

    CloseFile(F);
    nFilteredData := i;

    if nFilteredData > 0 then
    begin
      ShowMessage(IntToStr(nFilteredData) + ' data points loaded. Starting analysis...');
      AnalyzeFilteredSignal; // Call the main analysis procedure
    end
    else
    begin
      ShowMessage('No data loaded from the file.');
    end;
  end;
end;


procedure TForm1.AnalyzeFilteredSignal;
var
  i, refractory_period, last_qrs_index: Integer;
  SPKI, NPKI, Threshold, current_peak, avg_rr, total_rr: extended;
  peak_val: extended;
  peak_idx: integer;

  // --- NEW: Hilbert Transform FIR Filter Procedure ---
  procedure HilbertTransformFIR;
  const
    // Coefficients for a 15-tap FIR Hilbert Transformer.
    // These are standard coefficients for this type of filter.
    HilbertCoeffs: array[0..14] of extended =
      (0.0553, 0, -0.0656, 0, 0.0884, 0, -0.1592, 0,
       0.3183, 0, -0.6366, 0, 0, 0, 0);
    FilterOrder = 14;
    FilterDelay = 7; // (Order / 2)
  var
    t, j: integer;
    sum: extended;
  begin
    for t := 0 to nFilteredData - 1 do
    begin
      sum := 0;
      for j := 0 to FilterOrder do
      begin
        if (t - j >= 0) then
          sum := sum + FilteredSignal[t - j] * HilbertCoeffs[j];
      end;
      // The output is delayed by FilterDelay samples, so we shift it back
      if (t - FilterDelay >= 0) then
        HilbertOutput[t - FilterDelay] := sum;
    end;
    // Fill the end points that were missed due to the delay
    for t := nFilteredData - FilterDelay to nFilteredData - 1 do
      HilbertOutput[t] := 0;
  end;

  // --- NEW: Envelope Calculation Procedure ---
  procedure CalculateEnvelope;
  var t: integer;
  begin
    for t := 0 to nFilteredData - 1 do
      Envelope[t] := Sqrt(Sqr(FilteredSignal[t]) + Sqr(HilbertOutput[t]));
  end;

  // --- Helper procedures for P/T waves and UI (No changes needed) ---
  procedure Find_P_and_T_Waves;
  var
    t, rr_interval, p_win_start, p_win_end, t_win_start, t_win_end, search_idx: integer;
    max_val: extended;
  begin
    P_Count := 0;
    T_Count := 0;
    if QRS_Count < 2 then exit;

    for t := 0 to QRS_Count - 2 do
    begin
      rr_interval := QRS_Indices[t+1] - QRS_Indices[t];

      // Search for T-wave after QRS
      t_win_start := QRS_Indices[t] + Round(0.1 * rr_interval);
      t_win_end   := QRS_Indices[t] + Round(0.6 * rr_interval);
      if t_win_end >= nFilteredData then t_win_end := nFilteredData - 1;

      max_val := -1e9;
      peak_idx := -1;
      for search_idx := t_win_start to t_win_end do
      begin
        if FilteredSignal[search_idx] > max_val then
        begin
          max_val := FilteredSignal[search_idx];
          peak_idx := search_idx;
        end;
      end;
      if peak_idx <> -1 then
      begin
        T_Indices[T_Count] := peak_idx;
        Inc(T_Count);
      end;

      // Search for P-wave before next QRS
      p_win_start := QRS_Indices[t+1] - Round(0.3 * rr_interval);
      p_win_end   := QRS_Indices[t+1] - Round(0.08 * rr_interval);
      if p_win_start < 0 then p_win_start := 0;

      max_val := -1e9;
      peak_idx := -1;
      for search_idx := p_win_start to p_win_end do
      begin
        if FilteredSignal[search_idx] > max_val then
        begin
          max_val := FilteredSignal[search_idx];
          peak_idx := search_idx;
        end;
      end;
      if peak_idx <> -1 then
      begin
        P_Indices[P_Count] := peak_idx;
        Inc(P_Count);
      end;
    end;
  end;

  procedure UpdateChartAndLabels;
  var t: integer;
  begin
    ChartSeries_FilteredECG.Clear;
    ChartSeries_Integral.Clear; // Note the name change here
    ChartSeries_QRS.Clear;
    ChartSeries_P.Clear;
    ChartSeries_T.Clear;

    for t := 0 to nFilteredData - 1 do
    begin
      ChartSeries_FilteredECG.AddXY(FilteredTime[t], FilteredSignal[t]);
      ChartSeries_Integral.AddXY(FilteredTime[t], Envelope[t]); // Plotting the new envelope
    end;

    for t := 0 to QRS_Count - 1 do
      ChartSeries_QRS.AddXY(FilteredTime[QRS_Indices[t]], FilteredSignal[QRS_Indices[t]]);
    for t := 0 to P_Count - 1 do
      ChartSeries_P.AddXY(FilteredTime[P_Indices[t]], FilteredSignal[P_Indices[t]]);
    for t := 0 to T_Count - 1 do
      ChartSeries_T.AddXY(FilteredTime[T_Indices[t]], FilteredSignal[T_Indices[t]]);

    if QRS_Count > 1 then
    begin
      total_rr := 0;
      for t := 0 to QRS_Count - 2 do
        total_rr := total_rr + (FilteredTime[QRS_Indices[t+1]] - FilteredTime[QRS_Indices[t]]);
      avg_rr := total_rr / (QRS_Count - 1);
      HR_Label.Caption := FloatToStrF(60 / avg_rr, ffFixed, 8, 1) + ' BPM';
      RR_Label.Caption := FloatToStrF(avg_rr * 1000, ffFixed, 8, 1) + ' ms';
    end
    else
    begin
      HR_Label.Caption := '-- BPM';
      RR_Label.Caption := '-- ms';
    end;


  end;

// --- Main part of AnalyzeFilteredSignal ---
begin
  if nFilteredData < 20 then exit; // Need enough data for the filter
  fs := Round(1 / (FilteredTime[1] - FilteredTime[0]));

  // 1. Generate the envelope using the new method
  HilbertTransformFIR;
  CalculateEnvelope;

  // 2. QRS Detection with Adaptive Threshold (same logic, new input signal)
  QRS_Count := 0;
  SPKI := 0;
  NPKI := 0;
  Threshold := 0;
  last_qrs_index := 0;
  refractory_period := Round(0.2 * fs);

  // Initialize thresholds with first second of data
  current_peak := 0;
  for i := 0 to fs-1 do
  begin
    if Envelope[i] > current_peak then current_peak := Envelope[i];
  end;
  SPKI := 0.75 * current_peak;
  NPKI := 0.25 * current_peak;

  for i := 1 to nFilteredData - 2 do
  begin
    // Find peaks in the new Envelope signal
    if (Envelope[i] > Envelope[i-1]) and (Envelope[i] > Envelope[i+1]) then
    begin
      peak_val := Envelope[i];
      peak_idx := i;

      if (peak_idx - last_qrs_index > refractory_period) and (peak_val > Threshold) then
      begin
        // Use the same robust "Search-Back" logic
          var search_start, search_end, j, true_r_peak_index: integer;
          var max_val_in_search: extended;
          var search_window_size: integer;

        search_window_size := Round(0.150 * fs);
        search_start := peak_idx - search_window_size;
        search_end := peak_idx;

        if search_start < 0 then search_start := 0;
        if search_end >= nFilteredData then search_end := nFilteredData - 1;

        max_val_in_search := -1e9;
        true_r_peak_index := peak_idx;
        for j := search_start to search_end do
        begin
          if FilteredSignal[j] > max_val_in_search then
          begin
            max_val_in_search := FilteredSignal[j];
            true_r_peak_index := j;
          end;
        end;

        QRS_Indices[QRS_Count] := true_r_peak_index;
        Inc(QRS_Count);
        last_qrs_index := true_r_peak_index;

        SPKI := 0.125 * peak_val + 0.875 * SPKI;
      end
      else
      begin
        NPKI := 0.125 * peak_val + 0.875 * NPKI;
      end;

      Threshold := NPKI + 0.25 * (SPKI - NPKI);
    end;
  end;

  // 3. Find P and T waves (no changes needed here)
  Find_P_and_T_Waves;

  // 4. Display everything (no changes needed here)
  UpdateChartAndLabels;

end;

// --- START OF NEW SEGMENTATION AND FFT CODE ---

procedure TForm1.SegmentAndAnalyzeWaves;
var
  i, j: Integer;
  p_start, p_end, qrs_start, qrs_end, t_start, t_end: integer;
  p_half_width, qrs_half_width, t_half_width: integer;
  pr_seg, st_seg: TLineSeries;

  // --- Helper Procedure: Radix-2 Cooley-Tukey FFT (UNCHANGED) ---
  procedure FFT(var real_data, imag_data: array of extended; n: Integer; FORWARD: Boolean);
  var
    i, j, m, mmax, istep: integer;
    theta, w_re, w_im, wr_re, wr_im, temp_re, temp_im, temp_w_re: extended;
  begin
    // ... (Your existing FFT implementation is fine and does not need to be changed)
    j := 0;
    for i := 0 to n - 1 do
    begin
      if i < j then
      begin
        temp_re := real_data[i]; temp_im := imag_data[i];
        real_data[i] := real_data[j]; imag_data[i] := imag_data[j];
        real_data[j] := temp_re; imag_data[j] := temp_im;
      end;
      m := n div 2;
      while (m >= 1) and (j >= m) do
      begin
        j := j - m;
        m := m div 2;
      end;
      j := j + m;
    end;
    mmax := 1;
    while n > mmax do
    begin
      istep := mmax * 2;
      theta := 2 * pi / istep;
      if FORWARD then theta := -theta;
      wr_re := cos(theta);
      wr_im := sin(theta);
      for m := 0 to mmax - 1 do
      begin
        w_re := 1.0;
        w_im := 0.0;
        i := m;
        while i < n do
        begin
          j := i + mmax;
          temp_re := w_re * real_data[j] - w_im * imag_data[j];
          temp_im := w_re * imag_data[j] + w_im * real_data[j];
          real_data[j] := real_data[i] - temp_re;
          imag_data[j] := imag_data[i] - temp_im;
          real_data[i] := real_data[i] + temp_re;
          imag_data[i] := imag_data[i] + temp_im;
          temp_w_re := w_re;
          w_re := temp_w_re * wr_re - w_im * wr_im;
          w_im := temp_w_re * wr_im + w_im * wr_re;
          Inc(i, istep);
        end;
      end;
      mmax := istep;
    end;
  end;

  // --- Helper Procedure: Process and Plot FFT for a segment (UNCHANGED) ---
  procedure ProcessFFTForSegment(const segmentData: array of extended; targetSeries: TLineSeries);
  type
    TSpectrumPoint = record
      Frequency: extended;
      Magnitude: extended;
    end;
  var
    N, fft_size, i: Integer;
    real_fft, imag_fft: array of extended;
    mag, freq: extended;
    positive_spectrum: array of TSpectrumPoint;
  begin
    // ... (The mirroring logic from the previous step is correct and remains unchanged)
    N := Length(segmentData);
    if N = 0 then exit;
    fft_size := 1;
    while fft_size < N do fft_size := fft_size * 2;
    SetLength(real_fft, fft_size);
    SetLength(imag_fft, fft_size);
    for i := 0 to N - 1 do begin real_fft[i] := segmentData[i]; imag_fft[i] := 0; end;
    for i := N to fft_size - 1 do begin real_fft[i] := 0; imag_fft[i] := 0; end;
    FFT(real_fft, imag_fft, fft_size, true);
    targetSeries.Clear;
    SetLength(positive_spectrum, (fft_size div 2) + 1);
    for i := 0 to fft_size div 2 do
    begin
      mag := Sqrt(Sqr(real_fft[i]) + Sqr(imag_fft[i]));
      freq := i * fs / fft_size;
      positive_spectrum[i].Frequency := freq;
      positive_spectrum[i].Magnitude := mag;
    end;
    for i := (fft_size div 2) - 1 downto 1 do
    begin
      targetSeries.AddXY(-positive_spectrum[i].Frequency, positive_spectrum[i].Magnitude);
    end;
    for i := 0 to fft_size div 2 do
    begin
      targetSeries.AddXY(positive_spectrum[i].Frequency, positive_spectrum[i].Magnitude);
    end;
  end;

// --- Main part of SegmentAndAnalyzeWaves ---
begin
  // Exit if we don't have at least one full P-QRS-T cycle detected
  if (QRS_Count < 2) or (P_Count < 1) or (T_Count < 1) then exit;

  // Clear the time-domain series before plotting
  LineSeries1.Clear; LineSeries2.Clear; LineSeries3.Clear;

  p_half_width   := Round(0.060 * fs);
  qrs_half_width := Round(0.050 * fs);
  t_half_width   := Round(0.100 * fs);

  pr_seg := TLineSeries.Create(Self);
  st_seg := TLineSeries.Create(Self);
  pr_seg.LinePen.Color := clBlack;
  st_seg.LinePen.Color := clBlack;
 // Chart6.AddSeries(pr_seg);
 // Chart6.AddSeries(st_seg);

  // *** START OF THE FIX ***
  // We will no longer use a loop. We will process ONLY the first wave (i=0).
  i := 0;

  // Define the segments for the first detected P, QRS, and T waves
  p_start   := P_Indices[i] - p_half_width;
  p_end     := P_Indices[i] + p_half_width;
  qrs_start := QRS_Indices[i] - qrs_half_width;
  qrs_end   := QRS_Indices[i] + qrs_half_width;
  t_start   := T_Indices[i] - t_half_width;
  t_end     := T_Indices[i] + t_half_width;

  if p_start < 0 then p_start := 0;
  if qrs_end >= nFilteredData then exit;
  if t_end >= nFilteredData then t_end := nFilteredData - 1;

  for j := p_start to p_end do LineSeries1.AddXY(FilteredTime[j], FilteredSignal[j]);
  for j := qrs_start to qrs_end do LineSeries2.AddXY(FilteredTime[j]+0.525, FilteredSignal[j]);
  for j := t_start to t_end do LineSeries3.AddXY(FilteredTime[j], FilteredSignal[j]);
  for j := p_end to qrs_start do pr_seg.AddXY(FilteredTime[j]+0.525, FilteredSignal[j]);

  var
    p_data, qrs_data, t_data: array of extended;

  SetLength(p_data, p_end - p_start + 1);
  for j := 0 to Length(p_data) - 1 do p_data[j] := FilteredSignal[p_start + j];

  SetLength(qrs_data, qrs_end - qrs_start + 1);
  for j := 0 to Length(qrs_data) - 1 do qrs_data[j] := FilteredSignal[qrs_start + j];

  SetLength(t_data, t_end - t_start + 1);
  for j := 0 to Length(t_data) - 1 do t_data[j] := FilteredSignal[t_start + j];

  ProcessFFTForSegment(p_data, Series10);   // P-wave FFT
  ProcessFFTForSegment(qrs_data, Series13); // QRS-complex FFT
  ProcessFFTForSegment(t_data, Series14);   // T-wave FFT
  // *** END OF THE FIX ***
end;

end.
