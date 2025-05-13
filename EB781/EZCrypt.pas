unit EZCrypt;

interface

uses Windows, Classes;

type
  TWordTriple = Array[0..2] of Word;

function EncryptNSave(filename:string;var MI: TMemoryStream): boolean;
function LoadNDecrypt(filename:string;var MO: TMemoryStream): boolean;

Const
Key1: TWordTriple = ( $1234,$2345,$3456);

implementation

function MemoryEncrypt(Src: Pointer; SrcSize: Cardinal; Target: Pointer; TargetSize: Cardinal;Key:TWordTriple): boolean;
var
  pIn, pOut: ^byte;
  i : Cardinal;
begin
  if SrcSize = TargetSize then
  begin
    pIn := Src;
    pOut := Target;
    for i := 1 to SrcSize do
    begin
      pOut^ := pIn^ xor (Key[2] shr 8);
      Key[2] := Byte(pIn^ + Key[2]) * Key[0] + Key[1];
      inc(pIn);
      inc(pOut);
    end;
    Result := True;
  end else
    Result := False;
end;

function MemoryDecrypt(Src: Pointer; SrcSize: Cardinal; Target: Pointer; TargetSize: Cardinal;Key:TWordTriple ): boolean;
var
  pIn, pOut: ^byte;
  i : Cardinal;
begin
  if SrcSize = TargetSize then
  begin
    pIn := Src;
    pOut := Target;
    for i := 1 to SrcSize do
    begin
      pOut^ := pIn^ xor (Key[2] shr 8);
      Key[2] := byte(pOut^ + Key[2]) * Key[0] + Key[1];
      inc(pIn);
      inc(pOut);
    end;
    Result := True;
  end else
    Result := False;
end;

//PJ
function EncryptNSave(filename:string;var MI: TMemoryStream): boolean;
var
  MO: TMemoryStream;
 // Key:TWordTriple;
begin
    MO := TMemoryStream.Create;
  try
    MO.SetSize(MI.Size);
    MemoryEnCrypt(MI.Memory, MI.Size, MO.Memory, MO.Size,Key1);
    MO.SaveToFile(filename);
  finally
    MO.Free;
  end;
end;

function LoadNDecrypt(filename:string;var MO: TMemoryStream): boolean;
var
  MI: TMemoryStream;
//  Key:TWordTriple;
begin
  MI := TMemoryStream.Create;
  try
    MI.LoadFromFile(filename);
    MO.SetSize(MI.Size);
    MemoryDecrypt(MI.Memory, MI.Size, MO.Memory, MO.Size,Key1);
  finally
    MI.Free;
  end;
end;

end.
