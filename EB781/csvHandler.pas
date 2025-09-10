unit csvHandler;



interface
  uses  commonTypes, SysUtils, dialogs;

  function getLine(fileHandler, rowNumber: integer): TStringArray;
  function cellsInRow(fileHandler, rowNumber: integer): integer;
  function rowsInFile(fileHandler: integer): integer;
  function getLines(fileHandler: integer): TStringArray;
  function writeToFile(content: TSTringArray; path, fileName: String): boolean;

implementation

function writeToFile(content: TSTringArray; path, fileName: String): boolean;
var
  fullPath : string;
  i, fh: integer;
  contentString: AnsiString;
  sAnsi: AnsiString;
begin
  result := false;
  try

      contentString := '';
      for i := 0 to length(content) - 1 do
        begin
          if length(content[i]) > 1 then
            begin
              contentString := contentstring + content[i] + #13#10;
            end;
        end;
      copy(contentString,0,(length(contentString)-1));
      fullPath := path + fileName;
      result := true;
      if not DirectoryExists(path) then ForceDirectories(path);
      if   DirectoryExists(ExtractFileDir(fullPath))then
                        begin
                          if not fileexists(fullPath)
                              then begin
                                  fh:= filecreate(fullPath);
                              end
                              else  fh:=fileopen(fullPath,fmopenWrite or fmShareDenyNone);
                          sAnsi := AnsiString(contentString);   // konvertálás ANSI-ba
                          fileseek(fh,0,0);  //append Fájl végétõl visszalép 0 byte-ot és onnan kezdi, tehát a végérõl.
                          filewrite(fh,sAnsi[1],length(sAnsi));
                          FileClose(fh);
                        end;
      result := true;
  finally;
      FileClose(fh);
  end;


end;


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

    //if (bytesRead <> 1) then exit;
    fileContent := fileContent + char;
    if char = #13 then inc(lineCntr);

  until (bytesRead <> 1); //Fájl vége
     showmessage('lnrcntr: ' + inttostr(linecntr));      //itt még jó
  if (lineCntr <> 0) then
    begin

      //inc(lineCntr);
      SetLength(lines, lineCntr);

     // fillChar(lines, length(lines),'');

      lineNr := 0;
      for i := 1 to Length(fileContent)-1  do
        begin

          if fileContent[i] <> #13 then
          begin

            lines[lineNr] := lines[lineNr] + fileContent[i];

          end
            else inc(lineNr);

        end;

    end
  else
    begin

      setlength(lines,1);
      lines[0] := fileContent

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
      line[cellCntr] := line[cellCntr] + char;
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
