unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, XPMan, StdCtrls, Buttons, ExtCtrls, API, API_usage,
  Convert_Unit, ComCtrls, TeeProcs, TeEngine, Chart, Series, Spin,
  LanSpeed, UrlMon, ActiveX, Gauges, WinInet;

type
  cDownloadStatusCallback = class(TObject,IUnknown,IBindStatusCallback)
  private
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
    function OnStartBinding(dwReserved: DWORD; pib: IBinding): HResult; stdcall;
    function GetPriority(out nPriority): HResult; stdcall;
    function OnLowResource(reserved: DWORD): HResult; stdcall;
    function OnProgress(ulProgress, ulProgressMax, ulStatusCode: ULONG; szStatusText: LPCWSTR): HResult; stdcall;
    function OnStopBinding(hresult: HResult; szError: LPCWSTR): HResult; stdcall;
    function GetBindInfo(out grfBINDF: DWORD; var bindinfo: TBindInfo): HResult; stdcall;
    function OnDataAvailable(grfBSCF: DWORD; dwSize: DWORD; formatetc: PFormatEtc; stgmed: PStgMedium): HResult; stdcall;
    function OnObjectAvailable(const iid: TGUID; punk: IUnknown): HResult; stdcall;
end;

type
  TForm1 = class(TForm)
    Grp_Interfaces: TGroupBox;
    ComboBox1: TComboBox;
    Grp_Info_Interface: TGroupBox;
    Label1: TLabel;
    Image1: TImage;
    Panel2: TPanel;
    Edt_MTU: TEdit;
    Panel3: TPanel;
    Edt_Speed: TEdit;
    Panel4: TPanel;
    Edt_MAC: TEdit;
    Panel5: TPanel;
    Edt_received: TEdit;
    Panel6: TPanel;
    Edt_Envoye: TEdit;
    GroupBox1: TGroupBox;
    StatusBar1: TStatusBar;
    Graph_Download: TChart;
    Graph_Upload: TChart;
    Progress_Download: TProgressBar;
    Progress_Upload: TProgressBar;
    Pnl_Tx_Download: TPanel;
    Pnl_Tx_Upload: TPanel;
    Series2: TLineSeries;
    Series1: TLineSeries;
    Timer1: TTimer;
    Button1: TButton;
    Button2: TButton;
    GroupBox3: TGroupBox;
    CheckBox1: TCheckBox;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Memo1: TMemo;
    Label11: TLabel;
    Label12: TLabel;
    CheckBox2: TCheckBox;
    SpinEdit1: TSpinEdit;
    SpinEdit2: TSpinEdit;
    Label13: TLabel;
    Label14: TLabel;
    GroupBox4: TGroupBox;
    Edit1: TEdit;
    Edit2: TEdit;
    ComboBox2: TComboBox;
    Gauge1: TGauge;
    Button3: TButton;
    Button4: TButton;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Button5: TButton;
    SaveDialog1: TSaveDialog;
    Label21: TLabel;
    Label22: TLabel;
    Panel1: TPanel;
    Timer2: TTimer;
    Panel7: TPanel;
    Label15: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    ScrollBar1: TScrollBar;
    Label3: TLabel;
    CheckBox3: TCheckBox;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Button6: TButton;
    procedure FormCreate(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
    function CalculerAdresseMAC:string;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActualiserStats;
    procedure Timer1Timer(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure ScrollBar1Change(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure SpinEdit1Change(Sender: TObject);
    procedure SpinEdit2Change(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure ComboBox2Change(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
  private
    { Private-Deklarationen}
  public
    { Public-Deklarationen}
    procedure CaptureConsoleOutput(const ACommand, AParameters: String; AMemo: TMemo);
  end;

var
  Form1: TForm1;
  PtrInterface                  : PMIB_IFROW;
  PrecedentRecu,ActuelRecu      : PAnsiChar;
  PrecedentEnvoye,ActuelEnvoye  : PAnsiChar;
  PositionX                     : Double;
  usercancel                    : Boolean = False;
  FSekunden                     : integer;

const
  MAX_ADAPTER_DESCRIPTION_LENGTH = 128; // arb.
  MAX_ADAPTER_NAME_LENGTH = 256;        // arb.
  MAX_ADAPTER_ADDRESS_LENGTH = 8;       // arb.

type
  PIP_ADDRESS_STRING = ^IP_ADDRESS_STRING;
  IP_ADDRESS_STRING = packed record
    acString: array [1..16] of AnsiChar;
  end;

  PIP_MASK_STRING = ^IP_MASK_STRING;
  IP_MASK_STRING = IP_ADDRESS_STRING;

  PIP_ADDR_STRING = ^IP_ADDR_STRING;
  IP_ADDR_STRING = packed record
    Next : PIP_ADDR_STRING;
    IpAddress: IP_ADDRESS_STRING;
    IpMask : IP_MASK_STRING;
    Context : DWORD;
  end;

  time_t = int64;

  PIP_ADAPTER_INFO = ^IP_ADAPTER_INFO;
  IP_ADAPTER_INFO = packed record
    Next : PIP_ADAPTER_INFO;
    ComboIndex : DWORD;
    AdapterName : array [1..MAX_ADAPTER_NAME_LENGTH + 4] of AnsiChar ;
    Description : array [1..MAX_ADAPTER_DESCRIPTION_LENGTH + 4] of AnsiChar;
    AddressLength : UINT;
    Address : array [1..MAX_ADAPTER_ADDRESS_LENGTH] of Byte;
    Index : DWORD;
    dwType : UINT;
    DhcpEnabled : UINT;
    CurrentIpAddress : PIP_ADDR_STRING;
    IpAddressList : IP_ADDR_STRING;
    GatewayList : IP_ADDR_STRING;
    DhcpServer : IP_ADDR_STRING;
    HaveWins : Boolean;
    PrimaryWinsServer : IP_ADDR_STRING;
    SecondaryWinsServer : IP_ADDR_STRING;
    LeaseObtained : time_t;
    LeaseExpires : time_t;
  end;

  { WinINet API (Wininet.dll) and deletes an entry, along with its
    associated file, from the Windows Internet cache. }
function DeleteUrlCacheEntry(lpszUrlName: PChar): BOOL; stdcall;
  external 'wininet.dll' name 'DeleteUrlCacheEntryA';

  { Windows IP Helper API function (declared in Winapi.IpHlpApi with
    types in Winapi.IpTypes) that retrieves IPv4 network adapter
    details as a linked list of IP_ADAPTER_INFO (PIP_ADAPTER_INFO)
    structures. }
function GetAdaptersInfo(const pAdapterInfo: PIP_ADAPTER_INFO; const pOutBufLen: PULONG): DWORD; stdcall;
    external 'IPHLPAPI.DLL' name 'GetAdaptersInfo';

implementation

{$R *.dfm}
// determine exact file size
function FileSize(const aFilename: String): Int64;
  var
    info: TWin32FileAttributeData;
  begin
    result := -1;

    if NOT GetFileAttributesEx(PChar(aFileName), GetFileExInfoStandard, @info) then
      EXIT;

    result := Int64(info.nFileSizeLow) or Int64(info.nFileSizeHigh shl 32);
end;

// to delete a specific URL from the local Windows/Internet Explorer cache
function ClearUrlFromCache(const Url: string): Boolean;
var
  Err: DWORD;
begin
  Result := DeleteUrlCacheEntry(PChar(Url));
  if not Result then
  begin
    Err := GetLastError;
    // Not being in the cache often doesn't count as a real error
    if Err = ERROR_FILE_NOT_FOUND then
      Result := True;
  end;
end;

{ part of the IUnknown (or IInterface) implementation required when
  creating a custom callback object for URLDownloadToFile (using the
  IBindStatusCallback interface). }
function cDownloadStatusCallback._AddRef: Integer;
begin
  Result := 0;
end;

{ Correctly implementing the IBindStatusCallback COM interface for
  downloads (typically via URLDownloadToFile) and managing the reference
  counter for memory management. }
function cDownloadStatusCallback._Release: Integer;
begin
  Result := 0;
end;

{ Implementing QueryInterface is only necessary if you wish to support
  additional COM interfaces (such as IAuthenticate or IHttpNegotiate
  for authentication or custom HTTP headers) or if you are using a class
  that does not employ reference counting. }
function cDownloadStatusCallback.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  if(GetInterface(IID,Obj)) then
  begin
    Result := 0
  end else
  begin
    Result := E_NOINTERFACE;
  end;
end;

{ implemented as a method of the COM interface IBindStatusCallback
  (from the unit Winapi.UrlMon or UrlMon) in order to monitor the start
  of an asynchronous download—for example, via URLDownloadToFile. }
function cDownloadStatusCallback.OnStartBinding(dwReserved: DWORD; pib: IBinding): HResult;
begin
  Result := S_OK;
end;

{ is called by Windows (URLDownloadToFile or URLDownloadToCacheFile) to
  notify your application that the asynchronous download has begun and
  to pass you a reference to the IBinding interface. }
function cDownloadStatusCallback.GetPriority(out nPriority): HResult;
begin
  Result := S_OK;
end;

{ is a method of the Windows COM IBindStatusCallback interface
  (declared in the Winapi.UrlMon or Winapi.ActiveX units). }
function cDownloadStatusCallback.OnLowResource(reserved: DWORD): HResult;
begin
  Result := S_OK;
end;

{ is a method of the Windows COM interface IBindStatusCallback
  (declared in the Winapi.UrlMon or Winapi.ActiveX unit),
  typically implemented in a custom TDownloadStatusCallback class
  used alongside URLDownloadToFile. }
function cDownloadStatusCallback.OnStopBinding(hresult: HResult; szError: LPCWSTR): HResult; stdcall;
begin
  Result := S_OK;
end;

{ required method of the IBindStatusCallback interface (declared in the
  Winapi.UrlMon or UrlMon unit), which is typically implemented when
  using URLDownloadToFile to track download progress or handle
  cancellation. }
function cDownloadStatusCallback.GetBindInfo(out grfBINDF: DWORD; var bindinfo: TBindInfo): HResult; stdcall;
begin
  Result := S_OK;
end;

{ The COM interface `IBindStatusCallback` is used (often in combination
  with `URLDownloadToFile` or `URLOpenStream` from the `UrlMon` unit)
  to receive data chunks as they are being downloaded. }
function cDownloadStatusCallback.OnDataAvailable(grfBSCF: DWORD; dwSize: DWORD; formatetc: PFormatEtc; stgmed: PStgMedium): HResult;
begin
  Result := S_OK;
end;

{ This is a method of the COM interface IBindStatusCallback
  (from the Winapi.UrlMon unit), typically used within a custom
  class—such as TDownloadStatusCallback—for file downloads. }
function cDownloadStatusCallback.OnObjectAvailable(const iid: TGUID; punk: IUnknown): HResult; stdcall;
begin
  Result := S_OK;
end;

// starting the download
function cDownloadStatusCallback.OnProgress(ulProgress, ulProgressMax, ulStatusCode: ULONG; szStatusText: LPCWSTR): HResult;
var
  Punkte: Integer;
begin
  case ulStatusCode of
    { asynchronous downloads signal that the URL is being resolved and the
      server resource is being sought. }
    BINDSTATUS_FINDINGRESOURCE:
    begin
      Form1.StatusBar1.SimpleText := 'File was found...';
      if (usercancel = true) then
      begin
        Result := E_ABORT;
        exit;
      end;
    end;
    { A constant from the Windows API that describes the status of an
      asynchronous binding operation—typically a download
      via URLDownloadToFile. }
    BINDSTATUS_CONNECTING:
    begin
      Form1.Label16.Caption := 'Connecting...';
      if (usercancel = true) then
      begin
        Result := E_ABORT;
        exit;
      end;
    end;
    { Windows API constant used within the context of the
      IBindStatusCallback interface. }
    BINDSTATUS_BEGINDOWNLOADDATA:
    begin
      Form1.Gauge1.Progress := 0;
      Form1.Label16.Caption := 'The download has started...';
      Form1.Timer2.Enabled := true;
      if (UserCancel = true) then
      begin
        Result := E_ABORT;
        exit;
      end;
    end;
    { Start of the actual download. }
    BINDSTATUS_DOWNLOADINGDATA:
    begin
      Form1.Gauge1.Progress := MulDiv(ulProgress, 100, ulProgressMax);
      Form1.Panel1.Caption := IntToStr(FileSize(Form1.Edit2.Text)) + ' bytes';

      Punkte := FileSize(Form1.Edit2.Text);
      { Formatted with thousands separators (depending on Windows
        regional settings). }
      Form1.Panel1.Caption := FormatFloat('#,##0', Punkte) + ' bytes/s';

      Application.ProcessMessages;
      Form1.Label16.Caption := 'File is being downloaded...';

      if (UserCancel = true) then
      begin
        Form1.Label23.Caption := Form1.Pnl_Tx_Download.Caption;
        Form1.Label27.Caption := Form1.Pnl_Tx_Upload.Caption;

        if Form1.Edt_Speed.Text = '0 MB/s' then
        begin
          Form1.Label23.Caption := 'Monitoring off';
          Form1.Label27.Caption := 'Monitoring off';
        end;

        Result := E_ABORT;
        exit;
      end;
    end;
    { completion of the download }
    BINDSTATUS_ENDDOWNLOADDATA:
    begin
      Form1.Label23.Caption := Form1.Pnl_Tx_Download.Caption;
      Form1.Label27.Caption := Form1.Pnl_Tx_Upload.Caption;
      Form1.Label16.Caption := 'Download has finished';
      Punkte := FileSize(Form1.Edit2.Text);
      { Formatted with thousands separators (depending on Windows
        regional settings). }
      Form1.Panel1.Caption := FormatFloat('#,##0', Punkte) + ' bytes/s';

      if Form1.Edt_Speed.Text = '0 MB/s' then
      begin
        Form1.Label23.Caption := 'Monitoring off';
        Form1.Label27.Caption := 'Monitoring off';
      end;

      Form1.Timer2.Enabled := false;
    end;
  end;

  Application.ProcessMessages;
  Result := S_OK;
end;

{ determine the Windows logon username }
function GetUsername: String;
var
  Buffer: array[0..255] of Char;
  Size: DWord;
begin
  Size := SizeOf(Buffer);
  if not Windows.GetUserName(Buffer, Size) then
    RaiseLastOSError;     //RaiseLastWin32Error;
  SetString(Result, Buffer, Size - 1);
end;

{ custom procedure for querying network adapters or database connections. }
procedure GetConnectionNameList(List: TStrings);
var
  pAdapterList: PIP_ADAPTER_INFO;
  dwLenAdapter: DWORD;
  ErrorCode : DWORD;
begin
  List.Clear;
  pAdapterList := nil; // Everything to 0 ==> Determine required buffer size
  dwLenAdapter := 0;
  ErrorCode := GetAdaptersInfo(pAdapterList, @dwLenAdapter);

  { (Error code 111 / $6F) Winapi.Windows). It occurs when a provided
    memory buffer is too small to hold the requested data. }
  If ErrorCode <> ERROR_BUFFER_OVERFLOW then
    begin
      RaiseLastOSError();
      exit;
    end;

  { allocates a memory area on the heap and initializes it with zeros }
  pAdapterList := AllocMem(dwLenAdapter);

  try
    ErrorCode := GetAdaptersInfo(pAdapterList, @dwLenAdapter);
    If ErrorCode <> ERROR_SUCCESS then
      begin
        RaiseLastOSError();
        exit;
      end;

    { create network adapter list }
    while Assigned(pAdapterList) do
      begin
        {
        List.Add(Format('AdapterName: %s', [String(pAdapterList.AdapterName)]));
        List.Add(Format('Descpription: %s', [String(pAdapterList.Description)]));
        List.Add(Format('Index: %d', [pAdapterList.ComboIndex]));
        List.Add(Format('AddressLength: %d', [pAdapterList.AddressLength]));
        List.Add(Format('Address: %d', [UInt64(pAdapterList.Address)]));
        List.Add(Format('Index: %d', [pAdapterList.Index]));
        List.Add(Format('dwType: %d', [pAdapterList.dwType]));
        List.Add(Format('DHCP-Enabled: %d', [pAdapterList.DhcpEnabled]));
        }
        List.Add(Format('IpAddress: %s', [String(pAdapterList.IpAddressList.IpAddress.acString)]));
        List.Add(Format('IpMask: %s', [String(pAdapterList.IpAddressList.IpMask.acString)]));
        List.Add(Format('IpAddressList.Context: %d', [pAdapterList.IpAddressList.Context]));
        List.Add(Format('GatewayList.IpAddress: %s', [String(pAdapterList.GatewayList.IpAddress.acString)]));
        List.Add(Format('GatewayList.IpMask: %s', [String(pAdapterList.GatewayList.IpMask.acString)]));
        //List.Add(Format('GatewayList.Context: %d', [pAdapterList.GatewayList.Context]));
        List.Add(Format('DhcpServer.IpAddress: %s', [String(pAdapterList.DhcpServer.IpAddress.acString)]));
        List.Add(Format('DhcpServer.IpMask: %s', [String(pAdapterList.DhcpServer.IpMask.acString)]));
        List.Add(Format('DhcpServer.Context: %d', [pAdapterList.DhcpServer.Context]));
        List.Add(Format('IpAddressList.HaveWins: %d', [Integer(pAdapterList.HaveWins)]));
        List.Add(Format('PrimaryWinsServer.IpAddress: %s', [String(pAdapterList.PrimaryWinsServer.IpAddress.acString)]));
        List.Add(Format('PrimaryWinsServer.IpMask: %s', [String(pAdapterList.PrimaryWinsServer.IpMask.acString)]));
        List.Add(Format('PrimaryWinsServer.Context: %d', [pAdapterList.PrimaryWinsServer.Context]));
        List.Add(Format('SecondaryWinsServer.IpAddress: %s', [String(pAdapterList.SecondaryWinsServer.IpAddress.acString)]));
        List.Add(Format('SecondaryWinsServer.IpMask: %s', [String(pAdapterList.SecondaryWinsServer.IpMask.acString)]));
        List.Add(Format('SecondaryWinsServer.Context: %d', [pAdapterList.SecondaryWinsServer.Context]));

        Form1.Label7.Caption := Format('%s', [String(pAdapterList.Description)]);
        Form1.StatusBar1.Panels[3].Text := Format('%s', [String(pAdapterList.IpAddressList.IpAddress.acString)]);
        Form1.Label8.Caption := Format('%s', [String(pAdapterList.IpAddressList.IpAddress.acString)]);
        Form1.Label9.Caption := Format('%s', [String(pAdapterList.GatewayList.IpAddress.acString)]);
        Form1.StatusBar1.Panels[5].Text := Format('%s', [String(pAdapterList.GatewayList.IpMask.acString)]);
        Form1.Label10.Caption := Format('%s', [String(pAdapterList.DhcpServer.IpAddress.acString)]);
        pAdapterList := pAdapterList.Next;
      end;
   finally
     FreeMem(pAdapterList);
   end;
end;

{ generate Windows console output }
procedure TForm1.CaptureConsoleOutput(const ACommand, AParameters: String; AMemo: TMemo);
 const
   CReadBuffer = 2400;
 var
   saSecurity: TSecurityAttributes;
   hRead: THandle;
   hWrite: THandle;
   suiStartup: TStartupInfo;
   piProcess: TProcessInformation;
   pBuffer: array[0..CReadBuffer] of AnsiChar;
   dRead: DWord;
   dRunning: DWord;
 begin
   saSecurity.nLength := SizeOf(TSecurityAttributes);
   saSecurity.bInheritHandle := True;
   saSecurity.lpSecurityDescriptor := nil;

   if CreatePipe(hRead, hWrite, @saSecurity, 0) then
   begin
     FillChar(suiStartup, SizeOf(TStartupInfo), #0);
     suiStartup.cb := SizeOf(TStartupInfo);
     suiStartup.hStdInput := hRead;
     suiStartup.hStdOutput := hWrite;
     suiStartup.hStdError := hWrite;
     suiStartup.dwFlags := STARTF_USESTDHANDLES or STARTF_USESHOWWINDOW;
     suiStartup.wShowWindow := SW_HIDE;

     if CreateProcess(nil, PChar(ACommand + ' ' + AParameters), @saSecurity,
       @saSecurity, True, NORMAL_PRIORITY_CLASS, nil, nil, suiStartup, piProcess)
       then
     begin
       repeat
         dRunning := WaitForSingleObject(piProcess.hProcess, 100);
         Application.ProcessMessages();
         repeat
           dRead := 0;
           ReadFile(hRead, pBuffer[0], CReadBuffer, dRead, nil);
           pBuffer[dRead] := #0;
           OemToAnsi(pBuffer, pBuffer);
           AMemo.Lines.Add(String(pBuffer)); // invisible memo box
         until (dRead < CReadBuffer);
       until (dRunning <> WAIT_TIMEOUT);
       CloseHandle(piProcess.hProcess);
       CloseHandle(piProcess.hThread);
     end;
     CloseHandle(hRead);
     CloseHandle(hWrite);
   end;
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  PtrTable        : PMIB_IFTABLE;
  NumeroInterface : byte;
begin
  // Prevents panel flickering
  Panel1.DoubleBuffered := true;
  GroupBox4.DoubleBuffered := true;

  { To declare and instantiate a list of interfaces in Delphi
    (e.g., for the variable PorTable) }
  PtrTable := ListerInterfaces;

  { dynamically allocates memory on the heap in Delphi for a
    MIB_IFROW structure from the Windows API (iphlpapi.dll), which
    stores information about a network interface (such as MAC address,
    speed, or bytes sent/received). }
  GetMem(PtrInterface, SizeOf(MIB_IFROW));

  { display list in combobox }
  GetConnectionNameList(ComboBox1.Items);

  { frees the previously dynamically allocated memory for the pointer PtrTable. }
  FreeMem(PtrTable,SizeOf(PtrTable^));

  StatusBar1.Panels[1].Text := GetUsername;

  // set the measurement time to zero
  FSekunden := 0;
  Panel7.Caption := '00:00:00';
  Timer2.Interval := 1000;
  Timer2.Enabled := false;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  ComboBox1.ItemIndex := 14;
  ComboBox1.OnChange(sender);

  { determine the external IPv4 & IPv6 addresses }
  Memo1.Clear;
  CaptureConsoleOutput('cmd /c', 'curl -4 icanhazip.com', Memo1);
  Sleep(25);  // can sometimes take longer
  StatusBar1.Panels[3].Text := Memo1.Lines[4];
  Memo1.Clear;
  CaptureConsoleOutput('cmd /c', 'curl -6 icanhazip.com', Memo1);
  Sleep(25); // can sometimes take longer
  Label12.Caption := Memo1.Lines[4];
end;

procedure TForm1.ComboBox1Change(Sender: TObject);
begin
  { List the speeds of the detected network connection. }
  PtrInterface^.dwIndex := ComboBox1.ItemIndex;
  GetIfEntry(PtrInterface);
  Edt_MTU.Text := IntToStr(PtrInterface^.dwMtu);
  Edt_Speed.Text := IntToStr(PtrInterface^.dwSpeed);
  Edt_MAC.Text := CalculerAdresseMAC;
  Edt_received.Text := Convert_bytes(PtrInterface^.dwInOctets,True);
  Edt_Envoye.Text := Convert_bytes(PtrInterface^.dwOutOctets,True);
  PrecedentRecu := PAnsiChar(AnsiString( PtrInterface^.dwInOctets));
  PrecedentEnvoye := PAnsiChar(AnsiString(PtrInterface^.dwOutOctets));
  ActuelRecu:=0;
  ActuelEnvoye:=0;
  Progress_Download.Max:=0;
  Progress_Upload.Max:=0;

  { Configure the TCharts and transmit the maximum values.}
  Graph_Download.Series[0].Clear;
  Graph_Upload.Series[0].Clear;
  Graph_Download.BottomAxis.Maximum:= SpinEdit1.Value;
  Graph_Download.BottomAxis.Minimum:=0;
  Graph_Download.LeftAxis.Maximum:=0;
  Graph_Download.LeftAxis.Minimum:=0;
  Graph_Upload.BottomAxis.Maximum := SpinEdit2.Value;
  Graph_Upload.BottomAxis.Minimum:=0;
  Graph_Upload.LeftAxis.Maximum:=0;
  Graph_Upload.LeftAxis.Minimum:=0;
  PositionX:=0;
  ActualiserStats;

  { Determine whether the network rate is above or below 1GB.}
  if PtrInterface^.dwSpeed >= 1000000000 then
  begin
    Edt_Speed.Text := '1 GB/s';
  end else begin
    Edt_Speed.Text := IntToStr(PtrInterface^.dwSpeed) + ' MB/s';
  end;
end;

{ determine the MAC address }
function TForm1.CalculerAdresseMAC:string;
var
  IndexAdresse  : byte;
  AdresseMACTemp: string;
begin
  for IndexAdresse:=1 to PtrInterface^.dwPhysAddrLen do
  begin
    AdresseMACTemp:=AdresseMACTemp+IntToHex(PtrInterface^.bPhysAddr[IndexAdresse],2);
    if IndexAdresse<PtrInterface^.dwPhysAddrLen then
      AdresseMACTemp:=AdresseMACTemp+'-';
  end;
  if AdresseMACTemp='' then
    Result:='n/a'
  else
    Result:=AdresseMACTemp;
end;

{ set TChar to 3D/2D}
procedure TForm1.CheckBox1Click(Sender: TObject);
begin
  if CheckBox1.Checked = true then begin
    Graph_Download.View3D := true;
    Graph_Upload.View3D := true;
  end else begin
    Graph_Download.View3D := false;
    Graph_Upload.View3D := false;
  end;
end;

procedure TForm1.CheckBox2Click(Sender: TObject);
begin
  if CheckBox2.Checked = true then begin
  SetWindowPos(Handle, HWND_TOPMOST, Left,Top, Width,Height,
             SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE);
  end else begin
  SetWindowPos(Handle, HWND_NoTOPMOST, Left,Top, Width,Height,
             SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE);
  end;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  { could cause an access violation or memory corruption.

    FreeMem may only be used for raw memory that was previously explicitly
    requested using GetMem or AllocMem.}
  FreeMem(PtrInterface,SizeOf(PtrInterface^));
end;

{ update the overall status of the process }
procedure TForm1.ActualiserStats;
var
  PtrTable        : PMIB_IFTABLE;
begin
  PtrTable := ListerInterfaces;
  PtrInterface^.dwIndex := ComboBox1.ItemIndex;
  GetIfEntry(PtrInterface);
  FreeMem(PtrTable,SizeOf(PtrTable^));
end;

{ update and draw the status of the TCharts at intervals }
procedure TForm1.Timer1Timer(Sender: TObject);
var
  DebitUpload,DebitDownload:LongWord;
begin
  try
    ActualiserStats;
    ActuelRecu:= PAnsiChar(AnsiString( PtrInterface^.dwInOctets));
    ActuelEnvoye:= PAnsiChar(AnsiString(PtrInterface^.dwOutOctets));
    DebitDownload:=ActuelRecu-PrecedentRecu;
    DebitUpload:=ActuelEnvoye-PrecedentEnvoye;

    if DebitDownLoad>=(Progress_Download.Max+0.5) then
      Progress_Download.Max:=DebitDownload;
    Progress_Download.Position:=DebitDownload;

    if DebitUpload>=(Progress_Upload.Max+0.5) then
      Progress_Upload.Max:=DebitUpload;

    Progress_Upload.Position := DebitUpload;
    Pnl_Tx_Download.Caption := Convert_bytes(DebitDownload,True)+'/s';
    Pnl_Tx_Upload.Caption := Convert_bytes(DebitUpload,True)+'/s';
    Graph_Download.Series[0].AddXY(PositionX,DebitDownload);
    Graph_Upload.Series[0].AddXY(PositionX,DebitUpload);
    PositionX:=PositionX+1;

    if PositionX>Graph_Download.BottomAxis.Maximum then
    begin
      Graph_Download.BottomAxis.Maximum:=Graph_Download.BottomAxis.Maximum+1;
      Graph_Download.BottomAxis.Minimum:=Graph_Download.BottomAxis.Minimum+1;
      Graph_Upload.BottomAxis.Maximum:=Graph_Upload.BottomAxis.Maximum+1;
      Graph_Upload.BottomAxis.Minimum:=Graph_Upload.BottomAxis.Minimum+1;
    end;

    PrecedentRecu:=ActuelRecu;
    PrecedentEnvoye:=ActuelEnvoye;
  except
    on E: Exception do
      ShowMessage('Adapter Conection Error!' + E.Message);
  end;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  if Edt_Speed.Text = '0 Bit/sec' then
  begin
    Beep;
    MessageDlg('No Connection found"',mtError, [mbOK], 0);
    Exit;
  end;

  ComboBox1.Enabled := false;
  Timer1.Enabled := true;
  Button1.Enabled := false;
  Button2.Enabled := true;
  Label13.Enabled := false;
  Label14.Enabled := false;
  SpinEdit1.Enabled := false;
  SpinEdit2.Enabled := false;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  ComboBox1.Enabled := true;
  Timer1.Enabled := false;
  Button1.Enabled := true;
  Button2.Enabled := false;
  Label13.Enabled := true;
  Label14.Enabled := true;
  SpinEdit1.Enabled := true;
  SpinEdit2.Enabled := true;
end;

procedure TForm1.ScrollBar1Change(Sender: TObject);
begin
  Timer1.Interval := ScrollBar1.Position;
  Label3.Caption := IntToStr(ScrollBar1.Position) + ' (ms)';
end;

procedure TForm1.SpinEdit1Change(Sender: TObject);
begin
  ComboBox1.OnChange(sender);
end;

procedure TForm1.SpinEdit2Change(Sender: TObject);
begin
  ComboBox1.OnChange(sender);
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  cDownStatus : cDownloadStatusCallback;
  status: integer;
begin
  usercancel := false;
  StatusBar1.SetFocus;

  if Edt_Speed.Text = '0 MB/s' then
  begin
    Label23.Caption := 'Monitoring off';
    Label27.Caption := 'Monitoring off';
  end else begin
    Label23.Caption := 'measurement..';
    Label27.Caption := 'measurement..';
  end;

  try
    cDownStatus := cDownloadStatusCallBack.Create;
    FSekunden := 0;

    status := URLDownloadToFIle(nil,
                PChar(Edit1.Text),  // url
                PChar(Edit2.Text),  // destination path
                0,
                CDownStatus);
  finally
    cDownStatus.Free;
  end;

   if (status <> 0) then
      Form1.Label16.Caption := 'Download was cancelled';


  StatusBar1.SetFocus;
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
  if SaveDialog1.Execute then
    Edit2.Text := SaveDialog1.FileName;

  StatusBar1.SetFocus;
end;

procedure TForm1.Button4Click(Sender: TObject);
var
  Punkte: Integer;
begin
  usercancel := true;
  Timer2.Enabled := false;

  Punkte := FileSize(Form1.Edit2.Text);
  // Formatiert mit Tausendertrennzeichen (abhängig von den Windows-Regionseinstellungen)
  Form1.Panel1.Caption := FormatFloat('#,##0', Punkte) + ' bytes/s';

  ClearUrlFromCache(Edit2.Text);
  StatusBar1.SetFocus;
end;

procedure TForm1.ComboBox2Change(Sender: TObject);
begin
  // select download links
  case ComboBox2.ItemIndex of
    0 : Edit1.Text := 'http://ipv4.download.thinkbroadband.com/5MB.zip';
    1 : Edit1.Text := 'http://ipv4.download.thinkbroadband.com/10MB.zip';
    2 : Edit1.Text := 'http://ipv4.download.thinkbroadband.com/20MB.zip';
    3 : Edit1.Text := 'http://ipv4.download.thinkbroadband.com/50MB.zip';
    4 : Edit1.Text := 'http://ipv4.download.thinkbroadband.com/100MB.zip';
    5 : Edit1.Text := 'http://ipv4.download.thinkbroadband.com/200MB.zip';
    6 : Edit1.Text := 'http://ipv4.download.thinkbroadband.com/512MB.zip';
    7 : Edit1.Text := 'http://ipv4.download.thinkbroadband.com/1GB.zip';
    8 : Edit1.Text := 'http://ipv4.download.thinkbroadband.com/2GB.zip';
    9 : Edit1.Text := 'http://ipv4.download.thinkbroadband.com/5GB.zip';
  end;

  Gauge1.Progress := 0;
  Panel1.Caption := '0 bit/s';
  Panel7.Caption := '00.00.00 sec';
  Label23.Caption := '0 bytes/s';
  Label27.Caption := '0 bytes/s';
  Label16.Caption := 'start download for measurement..';
end;

{ calculate time measurement and output it in digital form }
procedure TForm1.Timer2Timer(Sender: TObject);
var
  Stunden, Minuten, Sek: Integer;
begin
  Inc(FSekunden);
  Stunden := FSekunden div 3600;
  Minuten := (FSekunden mod 3600) div 60;
  Sek     := FSekunden mod 60;

  Panel7.Caption := Format('%.2d:%.2d:%.2d', [Stunden, Minuten, Sek]);
end;

procedure TForm1.CheckBox3Click(Sender: TObject);
begin
  if CheckBox3.Checked = true then
    Form1.AlphaBlend := true
  else
    Form1.AlphaBlend := false;
  StatusBar1.SetFocus;
end;

// visible speed test options
procedure TForm1.Button6Click(Sender: TObject);
begin
  if GroupBox4.Visible = true then
  begin
    GroupBox4.Visible := false;
    Form1.Width := 398;
    Button6.Caption := 'Speed >>';
  end else begin
    GroupBox4.Visible := true;
    Form1.Width := 795;
    Button6.Caption := '<< Speed';
  end;
  StatusBar1.SetFocus;
end;

end.

