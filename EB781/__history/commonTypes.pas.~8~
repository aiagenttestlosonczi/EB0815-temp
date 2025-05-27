unit CommonTypes;

interface

uses
  classes;

type
  TStringArray = array of string;
 {
type variable = packed record
  name : string;
  comment : TStrings;
  used : boolean;
end;

type packOfVariables = packed record
  name : string;
  nrOfports : integer;
  ports : array of variable;
end;

type metrixVars = packed record
  inVars : packOfVariables;
  outVars : packOfVariables;
end;
}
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

