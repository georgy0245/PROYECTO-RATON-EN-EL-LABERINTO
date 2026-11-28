unit upartida;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils,dialogs;
type
  TDP=record //dtos de la partida
    nivel:integer;
    fils,cols:integer;
    matriz:array[1..8,1..8]of integer;
    filaMouse,colMouse:integer;
    valorAnterior:integer;
  end;

  { TPartida }

  TPartida=class
    private
      archivo:file of TDP;
      NA:string;
      estado:integer;
    public
      constructor crear();
      function guardar(datos: TDP): boolean;
      function cargar(var datos:TDP):boolean;
  end;

implementation

{ TPartida }

constructor TPartida.crear();
begin
  NA:='partida.dat';
  estado:=0;//cerrado
end;

function TPartida.guardar(datos: TDP): boolean;
begin
  Result:=false;
  if estado=0 then
    begin
      AssignFile(archivo,NA);
      {$I-}
      Rewrite(archivo);
      {$I+}
      if IOResult<>0 then
        begin
          ShowMessage('Error al CREAR archivo...');
          Exit;
        end;
      estado:=1;
    end
  else
    begin
      ShowMessage('El archivo se encuentra ABIERTO...');
      Exit;
    end;
  {$I-}
  Write(archivo,datos);
  {$I+}
  if IOResult<>0 then
    begin
      ShowMessage('Error al ESCRIBIR archivo...');
      CloseFile(archivo);
      estado:=0;
      Exit;
    end;
  CloseFile(archivo);
  estado:=0;
  Result:=true;
end;

function TPartida.cargar(var datos: TDP): boolean;
begin
  Result:=false;
  if(estado=0)then // Cerrado
    begin
      AssignFile(archivo,NA);
      {$I-}
      Reset(archivo); // ABRIR para lectura
      {$I+}
      if(IOResult<>0)then
        begin
          ShowMessage('Error al ABRIR archivo con TIPO...');
          exit;
        end;
      estado:=1; // Abierto
    end
  else
    begin
      ShowMessage('El Archivo con TIPO se encuentra ABIERTO...');
      exit;
    end;
  {$I-}
  Read(archivo,datos);
  {$I+}
  if(IOResult<>0)then
    begin
      ShowMessage('Error al LEER archivo con TIPO...');
      CloseFile(archivo);
      estado:=0;
      exit;
    end;
  CloseFile(archivo);
  estado:=0;
  Result:=true;
end;

end.

