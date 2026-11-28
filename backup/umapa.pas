unit umapa;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, umatriz; //se comunicara con la matriz
const
MAPA1: array[1..4,1..4] of integer =
((1,1,4,2),
 (1,2,2,2),
 (1,2,2,2),
 (5,2,1,1));

MAPA2: array[1..4,1..4] of integer =
((1,2,2,5),
 (1,2,1,2),
 (1,2,2,2),
 (4,2,1,1));

MAPA3: array[1..4,1..4] of integer =
((5,2,1,1),
 (1,2,2,1),
 (1,1,2,2),
 (4,2,2,1));
MAPA21: array[1..6,1..6] of integer =
((1,1,1,1,2,5),
 (1,1,1,2,2,1),
 (1,1,2,2,2,2),
 (1,1,2,2,1,2),
 (2,2,2,1,1,1),
 (4,2,1,1,1,1));

MAPA22: array[1..6,1..6] of integer =
((4,2,1,1,1,1),
 (2,2,1,1,1,1),
 (1,2,2,2,1,1),
 (1,1,2,2,2,1),
 (1,1,1,2,2,2),
 (1,1,2,2,1,5));

MAPA23: array[1..6,1..6] of integer =
((1,1,1,1,2,4),
 (1,1,1,2,2,2),
 (2,1,2,2,1,1),
 (2,2,2,2,1,1),
 (1,2,2,1,1,1),
 (5,2,1,1,1,1));
MAPA31: array[1..8,1..8] of integer =
((1,1,1,1,1,1,2,5),
 (1,1,1,1,2,2,2,1),
 (1,1,1,1,2,2,2,1),
 (1,1,1,2,2,2,1,1),
 (1,1,2,2,2,2,1,1),
 (1,1,2,2,2,1,1,1),
 (2,2,2,1,1,1,1,1),
 (4,2,1,1,1,1,1,1));

MAPA32: array[1..8,1..8] of integer =
((4,2,1,1,1,1,1,1),
 (2,2,1,1,1,1,1,1),
 (1,2,2,2,1,1,1,1),
 (1,1,2,2,2,1,1,1),
 (1,1,2,2,2,2,2,1),
 (1,1,1,2,2,2,2,1),
 (1,1,1,1,1,2,2,2),
 (1,1,1,1,1,1,1,5));

MAPA33: array[1..8,1..8] of integer =
((1,1,1,1,1,1,2,4),
 (1,1,1,1,1,2,2,2),
 (1,1,1,2,2,2,1,1),
 (1,1,2,2,2,2,1,1),
 (1,1,2,2,2,1,1,1),
 (1,2,2,2,1,1,1,1),
 (1,2,2,2,1,1,1,1),
 (5,2,1,1,1,1,1,1));
  //recordatorio 1=pared, 2=camino, 3=raton, 4=entrada, 5=salida
procedure cargarNivel1(M:TMatriz);
procedure cargarNivel2(M:TMatriz);
procedure cargarNivel3(M:TMatriz);

implementation

procedure cargarNivel1(M: TMatriz);
var
  f,c,op:integer;
begin
  M.setFils(4);
  M.setCols(4);
  op:=Random(3)+1;
  for f:=1 to 4 do
    for c:=1 to 4 do
      case op of
        1:M.setElem(f,c,MAPA1[f,c]);
        2:M.setElem(f,c,MAPA2[f,c]);
        3:M.setElem(f,c,MAPA3[f,c]);
      end;
end;

procedure cargarNivel2(M: TMatriz);
var
  f,c,op:integer;
begin
  M.setFils(6);
  M.setCols(6);
  op:=Random(3)+1;
  for f:=1 to 6 do
    for c:=1 to 6 do
      case op of
        1:M.setElem(f,c,MAPA21[f,c]);
        2:M.setElem(f,c,MAPA22[f,c]);
        3:M.setElem(f,c,MAPA23[f,c]);
      end;
end;

procedure cargarNivel3(M: TMatriz);
var
  f,c,op:integer;
begin
  M.setFils(8);
  M.setCols(8);
  op:=Random(3)+1;
  for f:=1 to 8 do
    for c:=1 to 8 do
      case op of
        1:M.setElem(f,c,MAPA31[f,c]);
        2:M.setElem(f,c,MAPA32[f,c]);
        3:M.setElem(f,c,MAPA33[f,c]);
      end;
end;

end.

