unit csvHandler;



interface
  uses  commonTypes, SysUtils;

  function getLine(fileHandler, rowNumber: integer): TStringArray;
  function cellsInRow(fileHandler, rowNumber: integer): integer;
  function rowsInFile(fileHandler: integer): integer;
  function getLines(fileHandler, rowNumber: integer): TStringArray;

implementation

function getLines(fileHandler: integer): TStringArray;
var
  i, bytesRead, lineCntr, lineNr : integer;
  fileContent : String;
  lines : TStringArray;
  char: AnsiChar;

begin
  fileContent := '';
  lineCntr := 0;

  fileSeek(fileHandler,0,0);
  repeat
    bytesRead := fileRead(fileHandler, char,1); //1 byte olvasása char-ba
    if (bytesRead <> 1) then exit;
    fileContent := fileContent + char;
    if char = #10 then inc(lineCntr);
  until (bytesRead <> 1); //Fájl vége

  if (lineCntr <> 0) then
    begin
      inc(lineCntr);
      SetLength(lines, lineCntr);
      fillChar(lines, sizeOf(lines),'');
      lineNr := 0;
      for i := 0 to Length(fileContent)-1  do
        begin
          if fileContent[i] <> #10 then lines[lineNr] := lines[lineNr] + fileContent[i]
            else inc(lineNr);
        end;
    end;

  result := lines;
end;


function rowsInFile(fileHandler: integer): integer;
var
  bytesRead : integer;
  char: AnsiChar;

begin
  result:= 0;
  fileSeek(fileHandler,0,0);
  repeat
    bytesRead := fileRead(fileHandler, char,1); //1 byte olvasása char-ba
    if (bytesRead <> 1) then exit;
    if (char = #10) then inc(result);

  until (bytesRead <> 1) ; //Fájl vége

  if result <> 0 then inc(result); //Mert 0-ról indult a számolás és darabszám kell.

end;

function cellsInRow(fileHandler, rowNumber: integer): integer;
var
  i, lineCntr, cellCntr, cellNr, bytesRead: integer;
  char: AnsiChar;

begin
  lineCntr:= 0;
  cellCntr := 1;

  fileSeek(fileHandler,0,0);
  repeat
    bytesRead := fileRead(fileHandler, char,1); //1 byte olvasása char-ba
    if (bytesRead <> 1) then exit;
    if (char = #10) then begin inc(lineCntr); continue end;
    if (lineCntr = rowNumber) and (char = ';') then inc(cellCntr);

  until (bytesRead <> 1) or (lineCntr > rowNumber); //Fájl vége vagy már nem kell a sor

  result := cellCntr;

end;

function getLine(fileHandler, rowNumber: integer): TStringArray;
var
  i, lineCntr, cellCntr, cellNr, bytesRead: integer;
  lineString : string;
  char: AnsiChar;
  line: TStringArray;
begin
  lineCntr:= 0;
  cellCntr := 1;
  lineString := '';


  fileSeek(fileHandler,0,0);
  repeat
    bytesRead := fileRead(fileHandler, char,1); //1 byte olvasása char-ba
    if (bytesRead <> 1) then exit;
    if char = #10 then begin inc(lineCntr); continue end;

    if (lineCntr = rowNumber) then
    begin
      line = line + char;
      if char = ';' then inc(cellCntr);
    end;

  until (bytesRead <> 1) or (lineCntr > rowNumber); //Fájl vége vagy már nem kell a sor

  setLength(line,cellCntr);
  FillChar(line, SizeOf(line), '');
  cellNr := 0;
  for i := 1 to length(lineString) do
  begin
    if lineString[i] <> ';'
      then line[cellNr] := line[cellNr] + lineString[i]
      else inc(cellNr);
  end;

  result := line;

end;
end.
