unit LanSpeed;

interface

uses
  Windows, SysUtils, Classes;

function GetLanSpeeds: TStringList;

implementation

const
  MAX_INTERFACE_NAME_LEN = 256;
  MAXLEN_PHYSADDR = 8;
  MAXLEN_IFDESCR = 256;

type
  MIB_IFROW = record
    wszName: array[0..MAX_INTERFACE_NAME_LEN - 1] of WideChar;
    dwIndex: DWORD;
    dwType: DWORD;
    dwMtu: DWORD;
    dwSpeed: DWORD;     // Speed ??in bits per second (bps)
    dwPhysAddrLen: DWORD;
    bPhysAddr: array[0..MAXLEN_PHYSADDR - 1] of Byte;
    dwAdminStatus: DWORD;
    dwOperStatus: DWORD;
    dwLastChange: DWORD;
    dwInOctets: DWORD;
    dwInUcastPkts: DWORD;
    dwInNUcastPkts: DWORD;
    dwInDiscards: DWORD;
    dwInErrors: DWORD;
    dwInUnknownProtos: DWORD;
    dwOutOctets: DWORD;
    dwOutUcastPkts: DWORD;
    dwOutNUcastPkts: DWORD;
    dwOutDiscards: DWORD;
    dwOutErrors: DWORD;
    dwOutQLen: DWORD;
    dwDescrLen: DWORD;
    bDescr: array[0..MAXLEN_IFDESCR - 1] of AnsiChar;
  end;
  PMIB_IFROW = ^MIB_IFROW;

  MIB_IFTABLE = record
    dwNumEntries: DWORD;
    table: array[0..0] of MIB_IFROW;
  end;
  PMIB_IFTABLE = ^MIB_IFTABLE;

function GetIfTable(pIfTable: PMIB_IFTABLE; var pdwSize: ULONG; bOrder: BOOL):
        DWORD; stdcall; external 'iphlpapi.dll';

function GetLanSpeeds: TStringList;
var
  pIfTable: PMIB_IFTABLE;
  dwSize: ULONG;
  i: Integer;
  AdapterName: string;
  SpeedMbps: Double;
begin
  Result := TStringList.Create;
  dwSize := 0;

  // Determine the required buffer size
  if GetIfTable(nil, dwSize, False) = ERROR_INSUFFICIENT_BUFFER then
  begin
    GetMem(pIfTable, dwSize);
    try
      if GetIfTable(pIfTable, dwSize, False) = NO_ERROR then
      begin
        for i := 0 to pIfTable^.dwNumEntries - 1 do
        begin
          // Type 6 = Ethernet (MIB_IF_TYPE_ETHERNET), Status 5 = Operational (Connected)
          if (pIfTable^.table[i].dwType = 6) and (pIfTable^.table[i].dwOperStatus = 5) then
          begin
            SetString(AdapterName, pIfTable^.table[i].bDescr, pIfTable^.table[i].dwDescrLen);
            AdapterName := Trim(AdapterName);
            
            // Conversion from bit/s to Mbit/s
            SpeedMbps := pIfTable^.table[i].dwSpeed / 1000000;
            Result.Add(Format('%s: %.0f MBit/s', [AdapterName, SpeedMbps]));
          end;
        end;
      end;
    finally
      FreeMem(pIfTable);
    end;
  end;
end;

end.