unit tableHandler;

interface

  uses JvStringGrid, SysUtils, Dialogs, Graphics, commonTypes;

  procedure setHeader(table: TJvStringGrid; header: TStringArray);
  procedure fillUpWithExamples(table: TJvStringGrid; nrOfLines: integer);
  procedure addRowBefore(table: TJvStringGrid; var selectedRow: integer);
  procedure addRowAfter(table: TJvStringGrid; var selectedRow: integer);
  procedure deleteSelectedRow (table: TJvStringGrid; var selectedRow: integer);
  procedure disableTable (table: TJvStringGrid);
  procedure enableTable (table: TJvStringGrid);
  procedure updateRow(table: TJvStringGrid; var selectedRow: integer; var content: TStringArray);
  function getDataFromSelectedRow (table: TJvStringGrid) : TStringArray;
  procedure emptyTable(table: TJvStringGrid);

implementation

procedure emptyTable(table: TJvStringGrid);
var
  i, j, colNr, fCol :integer;
begin
  colNr := table.ColCount;
  fCol := table.FixedCols;
  for i := table.RowCount downto 1 do
    begin
      if i>2 then deleteSelectedRow(table, i)
        else
          begin
             for j := fCol to colNr do table.Cells[j,i] := '';
          end;

    end;
end;

function getDataFromSelectedRow(table : TJvStringGrid): TStringArray;
var
  i : integer;
  arr : TStringArray;
begin
  SetLength(arr, table.ColCount - table.FixedCols);

  for i := table.FixedCols to table.ColCount - 1 do arr[i] := table.Cells[i,table.Row];

  Result := arr;
end;

procedure updateRow(table: TJvStringGrid; var selectedRow: integer; var content: TStringArray);
var
  col: integer;
begin
  if Length(content) > table.ColCount  then
    begin
      ShowMessage('Túl sok adat! Oszlopok száma: ' + IntToStr(table.ColCount)+ ', beírandó adat: ' + IntToStr(Length(content)));
      exit;
    end;
  for col := 0 to table.ColCount - 1 do
    begin
      if content[col] <> '' then  table.Cells[col,selectedRow] := content[col]
      else table.Cells[col,selectedRow] := '';
    end;
end;

procedure disableTable(table: TJvStringGrid);
begin
  table.Enabled:= false;
  table.Color:= clBtnFace;
  table.FixedColor := clBtnShadow;
end;

procedure enableTable(table: TJvStringGrid);
begin
  table.Enabled:= true;
  table.Color:= clWhite;
  table.FixedColor := clSkyBlue;
end;

procedure deleteSelectedRow(table: TJvStringGrid; var selectedRow: integer);
  var
    row, col: integer;
  begin
    if selectedRow<>0 then
      begin
        for row := selectedRow to table.RowCount-2 do
          for col := 0 to table.ColCount - 1 do
          begin
//            if col = 0 then table.Cells[col, row] := IntToStr(row)
//            else
//              begin
//
//              end;
            table.Cells[col, row] := table.Cells[col, row+1];
          end
      end
    else ShowMessage('A fejléc nem törölhetõ!');

    table.RowCount := table.RowCount-1;
  end;

procedure setHeader(table: TJvStringGrid; header: TStringArray);
   var
     i: integer;
   begin
    table.ColCount := Length(header);
    for i := 0 to Length(header)-1 do
       begin
         table.Cells[i,0] := header[i];
       end;
   end;

procedure fillUpWithExamples(table: TJvStringGrid; nrOfLines : integer);
  var
    i, j, counter : integer;
  begin
        counter :=1;
       for i := 0 to table.ColCount - 1 do
        for j := 1 to nrOfLines do
        begin
          if j = table.RowCount then  table.RowCount :=  table.RowCount + 1;
          if i = 0 then table.Cells[i,j] := IntToStr(j)
          else
            begin
              table.Cells[i,j] := 'example_' + IntToStr(counter);
              counter := counter +1;
            end;


        end;
  end;

procedure addRowBefore(table: TJvStringGrid; var selectedRow: integer);
   var
    row, col: integer;
   begin
      table.RowCount := table.RowCount + 1;
           for row := table.RowCount - 1 downto selectedRow do
            for col := 0 to table.ColCount - 1 do
              if col = 0 then table.Cells[col, row]:= IntToStr(row)
                else
                begin
                  if row = selectedRow then  table.Cells[col, row] := ''
                  else table.Cells[col, row] := table.Cells[col, row-1];

                end;
   end;

procedure addRowAfter(table: TJvStringGrid; var selectedRow: integer);
   var
    row, col: integer;
   begin
      table.RowCount := table.RowCount + 1;
           for row := table.RowCount - 1 downto selectedRow+1 do
            for col := 0 to table.ColCount - 1 do
              if col = 0 then table.Cells[col, row]:= IntToStr(row)
                else
                begin
                  if row = selectedRow+1 then  table.Cells[col, row] := ''
                  else table.Cells[col, row] := table.Cells[col, row-1];

                end;
   end;

end.
