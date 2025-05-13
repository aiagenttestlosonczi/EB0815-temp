unit CommonTypes;

interface

type
  TStringArray = array of string;

type variable = packed record
  name : string;
  comment : string;
  used : boolean;
end;

type packOfVariables = array of variable;

type metrixVars = packed record
  inVars : packOfVariables;
  outVars : packOfVariables;
end;


type singlePort = packed record
  number : integer;
  comment : string;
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

implementation

end.

