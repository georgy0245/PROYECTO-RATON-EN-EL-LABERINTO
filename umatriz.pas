unit umatriz;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, grids, dialogs;
const
  MAX_FILS=8;
  MAX_COLS=8;
type

  { TMatriz }

  TMatriz=class
    private
      elem:array[1..MAX_FILS,1..MAX_COLS]of integer;
      fils,cols:integer;
    public
      constructor crear();
      procedure setFils(fil:integer);
      function getFils():integer;
      procedure setCols(col:integer);
      function getCols():integer;
      procedure setElem(fil,col,ele:integer);
      function getElem(fil,col:integer):integer;
      procedure mostrar(ma:TStringGrid);
    end;

implementation

{ TMatriz }

constructor TMatriz.crear();
var
  f,c:integer;
begin
  fils:=0;
  cols:=0;
  for f:=1 to MAX_FILS do
    for c:=1 to MAX_COLS do
      elem[f,c]:=0;
end;

procedure TMatriz.setFils(fil: integer);
begin
  if(fil>=0)and(fil<=MAX_FILS)then
    fils:=fil
  else
    showMessage('Fila fuera de rango...');
end;

function TMatriz.getFils: integer;
begin
  result:=fils;
end;

procedure TMatriz.setCols(col: integer);
begin
  if(col>=0)and(col<=MAX_COLS)then
    cols:=col
  else
    showMessage('Columna fuera de rango...');
end;

function TMatriz.getCols(): integer;
begin
  result:=cols;
end;

procedure TMatriz.setElem(fil, col, ele: integer);
begin
  if(fil>=1)and(fil<=fils)then
    begin
      if(col>=1)and(col<=cols)then
        elem[fil,col]:=ele
      else
        showMessage('Columna fuera de rango...');
    end
  else
    showMessage('Fila fuera de rango...');
end;

function TMatriz.getElem(fil, col: integer): integer;
begin
  if(fil>=1)and(fil<=fils)then
    begin
      if(col>=1)and(col<=cols)then
        result:=elem[fil,col]
      else
        result:=-999;
    end
  else
    result:=-999;
end;

procedure TMatriz.mostrar(ma:TStringGrid);
var
  f,c:integer;
begin
  ma.RowCount:=fils;
  ma.ColCount:=cols;
  //ajusta el tamano de la matriz en 60 pixeles
  ma.DefaultColWidth:=60;
  ma.DefaultRowHeight:=60;
  //ajusta el tamano
  ma.Width:=cols*ma.DefaultColWidth+2;
  ma.Height:=fils*ma.DefaultRowHeight+2;
  //centrar la matriz
  ma.Left:=((ma.Parent.ClientWidth-ma.Width) div 2)+30;
  ma.Top:=(ma.Parent.ClientHeight-ma.Height) div 2;
  for f:=1 to fils do
    for c:=1 to cols do
      ma.cells[c-1,f-1]:=IntToStr(elem[f,c]);
end;

end.

