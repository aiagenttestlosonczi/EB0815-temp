unit CommonTypes;

interface

uses
  classes;

type
  TStringArray = array of string;

///---PLC portok-----------------------------------
type singlePort = packed record
  name : String;
  comment : TStringList;
  isUsed : boolean;
end;

type packOfPorts = packed record
  name : string;
  nrOfports : integer;
  ports : array of singlePort;
end;

type device = packed record
  inPorts : packOfPorts;
  outPorts : packOfPorts;
  name : string;
end;
///---------------------------PLC portok-----------

implementation

end.

