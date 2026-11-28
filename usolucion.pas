unit usolucion;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, umatriz;
type

  { TSolucion }

  TSolucion=class
    private
      find:boolean;
      recorrido:array[1..8,1..8]of boolean;
      caminoF:array[1..64]of integer;
      caminoC:array[1..64]of integer;
      dimCamino:integer;
      procedure DFS(M:TMatriz;fila,columna:integer);
    public
      constructor crear();
      function buscar(M:TMatriz):boolean;
      function getDimCamino():integer;
      function getFilaCamino(pos: integer): integer;
      function getColCamino(pos: integer): integer;
  end;

implementation

{ TSolucion }

procedure TSolucion.DFS(M: TMatriz; fila, columna: integer);
var
  valor:integer;
begin
  if(fila<1)or(fila>M.getFils())or(columna<1)or(columna>M.getcols())then//evitar salir de los limites
    exit;
  valor:=M.getElem(fila,columna);
  if(valor=1)or recorrido[fila,columna]then //evitar paredes y casillas visitadas
    exit;
  recorrido[fila,columna]:=true;
  Inc(dimCamino);
  caminoF[dimCamino]:=fila;
  caminoC[dimCamino]:=columna;
  if valor=5 then
    begin
      find:=true;
      exit;
    end;
  DFS(M,fila-1,columna);//explorar las 4 direcciones
  DFS(M,fila+1,columna);
  DFS(M,fila,columna-1);
  DFS(M,fila,columna+1);
  if not find then
    Dec(dimCamino)
end;

constructor TSolucion.crear();
begin
  find:=false;
  dimCamino:=0;
end;

function TSolucion.buscar(M: TMatriz): boolean;
var
  f,c:integer;
begin
  find:=false;
  dimCamino:=0;
  for f:=1 to M.getFils()do//reiniciar casillas visitadas
    for c:=1 to M.getCols()do
      recorrido[f,c]:=false;
  for f:=1 to M.getFils()do//buscar la entrada=4
    for c:=1 to M.getCols()do
      if(M.getElem(f,c)=3)then
        begin
          DFS(M,f,c);
          break;
        end;
  result:=find;
end;

function TSolucion.getDimCamino(): integer;
begin
  result:=dimCamino;
end;

function TSolucion.getFilaCamino(pos:integer): integer;
begin
  result:=caminoF[pos];
end;

function TSolucion.getColCamino(pos:integer): integer;
begin
  result:=caminoC[pos];
end;

end.

