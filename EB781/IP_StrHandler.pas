unit IP_StrHandler;



interface uses Classes;
  function splitStr(strToSplit : String; delimeter: Char) : TStringList;


implementation

function splitStr(strToSplit : String; delimeter: Char) : TStringList;
var
  SL : TStringList;

begin
  SL := TStringList.Create;
  SL.Delimiter := delimeter;
  SL.StrictDelimiter := True;
  SL.DelimitedText := strToSplit;
  Result := SL;

end;


end.
