unit umouse;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, umatriz;//se comunica de a la matriz
type

  { TMouse }

  TMouse=class
    private
      fila,columna:integer;
      VA:integer;//valor anterior
      v:boolean;//victoria
    public
      constructor crear();
      function getfil():integer;
      function getcol():integer;
      procedure setfil(f:integer);
      procedure setcol(c: integer);
      procedure busini(M:TMatriz);//buscaremos la 4=inicio del nivel
      procedure setMouse(M:TMatriz);
      procedure mover(M:TMatriz; direccion:char);
      function getV():boolean;
      procedure moverA(M:TMatriz;f,c:integer);
      function getVA():integer;//para guardar la partida
      procedure cargarEstado(f,c,valorAnterior:integer);//para cargar partida
  end;


implementation

{ TMouse }

constructor TMouse.crear();
begin
  fila:=0;
  columna:=0;
  VA:=4;//en raton siempre aparecera en la entrada
  v:=false;
end;

function TMouse.getfil(): integer;
begin
  result:=fila;
end;

function TMouse.getcol(): integer;
begin
  result:=columna;
end;

procedure TMouse.setfil(f: integer);
begin
  fila:=f;
end;

procedure TMouse.setcol(c: integer);
begin
  columna:=c;
end;

procedure TMouse.busini(M: TMatriz);
var
  f,c:integer;
begin
  for f:=1 to M.getFils()do
    for c:=1 to M.getCols()do
      if(M.getElem(f,c)=4)then//buscaremos en la matriz la entrada
        begin
          fila:=f;
          columna:=c;
          exit;
        end;
end;

procedure TMouse.setMouse(M: TMatriz);
begin
  VA:=4;
  v:=false;
  M.setElem(fila,columna,3);
end;

procedure TMouse.mover(M: TMatriz; direccion: char);
var
  nf,nc:integer;//nuevafila nuevacolumna
begin
  if(v)then
    exit;
  //copiamos la posicion actual
  nf:=fila;
  nc:=columna;
  //calculamos la nueva posicion
  case UpCase(direccion)of
     'W':nf:=nf-1;//arriba
     'S':nf:=nf+1;//abajo
     'A':nc:=nc-1;//izquierda
     'D':nc:=nc+1;//derecha
  else
    exit;
  end;
  //implementar las colisiones
  if((nf<1)or(nf>M.getFils()))or((nc<1)or(nc>M.getCols()))then
    exit;//comprobar que no salga de los limites
  if(M.getElem(nf,nc)=1)then
    exit;//comprobar que no sea una pared
  M.setElem(fila,columna,VA);//recuperamos el valor de la casilla anterior
  VA:=M.getElem(nf,nc);//guaradmos lo que habia en la nueva casilla
  fila:=nf;//actulizar la posicion del raton
  columna:=nc;
  M.setElem(fila,columna,3);//colocamos al raton
  if(VA=5)then//detectar si llego al final
    v:=true;
end;

function TMouse.getV(): boolean;
begin
  result:=v;
end;

procedure TMouse.moverA(M: TMatriz; f, c: integer);
begin
  M.setElem(fila,columna,VA);//RESTAURAR LA CASILLA ANTEIOR
  VA:=M.getElem(f,c);//guardar valor
  fila:=f;//actualizar la posicion del raton
  columna:=c;
  M.setElem(fila,columna,3);
  if(VA=5)then//comprobar si llego a la salida
    V:=true;
end;

function TMouse.getVA(): integer;
begin
  result:=VA;
end;

procedure TMouse.cargarEstado(f, c, valorAnterior: integer);
begin
  fila:=f;
  columna:=c;
  VA:=valorAnterior;
  v:=false;
end;

end.

