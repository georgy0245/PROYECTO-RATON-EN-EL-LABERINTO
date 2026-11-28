unit uventana;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, Grids, StdCtrls,
  umatriz, umapa, umouse, LCLType, ExtCtrls, usolucion, upartida, FPReadPNG, Types, MMSystem;

type

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    ImgVictoria: TImage;
    ImgFondo: TImage;
    SG: TStringGrid;
    Timer1: TTimer;
    Timer2: TTimer;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender:TObject;var key:word; shift:TshiftState);
    procedure cargarNivel();
    procedure ImgVictoriaClick(Sender: TObject);
    procedure ImgFondoClick(Sender: TObject);
    procedure SGDrawCell(Sender: TObject; aCol, aRow: Integer; aRect: TRect;
      aState: TGridDrawState);
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
  private
    M:TMatriz;
    PI:boolean;//partida iniciada
    R:TMouse;//el raton
    S:TSolucion;//solucion
    nivel:integer;
    posCamino:integer;
    automatico:boolean;
    P:TPartida;
    DP:TDP;
    //imagens
    imgCesped:TPicture;
    imgPared:TPicture;
    imgPortalMorado:TPicture;
    imgPortalVerde:TPicture;
    imgRatonC:TPicture;
    imgRatonI:TPicture;
    imgQueso:TPicture;
    imgRatonW:TPicture;
    imgRatonA:TPicture;
    imgRatonS:TPicture;
    imgRatonD:TPicture;
    direccion:char;//direccion actual del raton
    //guardar y cargar
    rutaSonidos:string;
    procedure prepararDatos();
    procedure restaurarDatos();
    procedure ajustarVictoria();
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
var
  ruta:string;
begin
  SG.Visible:=false;
  Button3.Enabled:=false;
  Button4.Enabled:=false;
  Button6.Enabled:=false;
  ruta:='C:\Users\GEORGE\Desktop\TRABA_UNI\INF120-SF 2026-2\PROYECTO\CODIGO\imagenes\';
  Randomize;//evitar reiniciar la secuencia aleatoria
  PI:=false;
  M:=TMatriz.crear();
  R:=TMouse.crear();
  Form1.KeyPreview:=true;//activamos la deteccion del teclado
  nivel:=1;
  S:=TSolucion.crear();
  posCamino:=0;
  automatico:=false;
  direccion:='I';
  P:=TPartida.crear();
  // Crear las imágenes
  imgCesped:=TPicture.Create;
  imgPared:=TPicture.Create;
  imgPortalMorado:=TPicture.Create;
  imgPortalVerde:=TPicture.Create;
  imgRatonI:=TPicture.Create;
  imgQueso:=TPicture.Create;
  imgRatonW:=TPicture.Create;
  imgRatonA:=TPicture.Create;
  imgRatonS:=TPicture.Create;
  imgRatonD:=TPicture.Create;
  // Cargar los archivos PNG
  imgCesped.LoadFromFile(ruta+'cesped.png');
  imgPared.LoadFromFile(ruta+'pared.png');
  imgPortalMorado.LoadFromFile(ruta+'PortalMorado.png');
  imgPortalVerde.LoadFromFile(ruta+'PortalVerde.png');
  imgRatonI.LoadFromFile(ruta+'RatonI.png');
  imgQueso.LoadFromFile(ruta+'quesoC.png');
  imgRatonW.LoadFromFile(ruta+'ratonW.png');
  imgRatonA.LoadFromFile(ruta+'ratonA.png');
  imgRatonS.LoadFromFile(ruta+'ratonS.png');
  imgRatonD.LoadFromFile(ruta+'ratonD.png');
  ImgVictoria.Picture.LoadFromFile(ruta+'ratonEat.png');
  ImgVictoria.visible:=false;
  //sonido
  rutaSonidos:='C:\Users\GEORGE\Desktop\TRABA_UNI\INF120-SF 2026-2\PROYECTO\CODIGO\sonidos\';
end;

procedure TForm1.FormKeyDown(Sender: TObject; var key: word; shift: TshiftState);
begin
  case key of
    Ord('W'),Ord('w'): direccion:='W';
    Ord('A'),Ord('a'): direccion:='A';
    Ord('S'),Ord('s'): direccion:='S';
    Ord('D'),Ord('d'): direccion:='D';
    VK_UP: direccion:='W';
    VK_DOWN: direccion:='S';
    VK_LEFT: direccion:='A';
    VK_RIGHT: direccion:='D';
  end;
  if(direccion<>'I')and PI and (not automatico) then
    begin
      R.mover(M,direccion);
      M.mostrar(SG);
      SG.Invalidate;
      Timer2.Enabled:=false;
      Timer2.Enabled:=true;
      if R.getV()then
        begin
          if(nivel<3)then
            begin
              PlaySound(PChar(rutaSonidos+'finalnivel.wav'),0,SND_FILENAME or SND_ASYNC);//sondio al finalizar nivel
              showMessage('NIVEL COMPLETADO');
              Inc(nivel);
              cargarNivel();
            end
          else
            begin
              SG.Visible:=false;
              ImgVictoria.Visible:=true;
              ImgVictoria.BringToFront;
              PlaySound(PChar(rutaSonidos+'finalf.wav'),0,SND_FILENAME or SND_ASYNC);
              showMessage('FELICIDADES!!!! GANASTE');
              PI:=false;
            end;
        end;
    end;
  key:=0;
end;

procedure TForm1.cargarNivel();
begin
  ImgVictoria.Visible:=false;
  case nivel of
    1:cargarNivel1(M);
    2:cargarNivel2(M);
    3:cargarNivel3(M);
  end;
  R.busini(M);//BUSCAR ENTRADA
  R.setMouse(M);//COLCAR RATON
  SG.Visible:=true;
  Button3.Enabled:=true;
  Button4.Enabled:=true;
  Button6.Enabled:=true;
  M.mostrar(SG);//mostrar el mapa
  ajustarVictoria();//ajustar el tamano de apicion de victoria
end;

procedure TForm1.ImgVictoriaClick(Sender: TObject);
begin

end;

procedure TForm1.ImgFondoClick(Sender: TObject);
begin

end;

procedure TForm1.SGDrawCell(Sender: TObject; aCol, aRow: Integer; aRect: TRect;
  aState: TGridDrawState);   //las iamgens de la matriz
var
  valor:integer;
  img:TPicture;
begin
  valor:=M.getElem(aRow+1,aCol+1);
  img:=nil;
  //selecinar la imagensegun el valor
  case valor of
    1: img:=imgPared;
    2: img:=imgCesped;
    3:
      case direccion of
        'W': img:=imgRatonW;
        'A': img:=imgRatonA;
        'S': img:=imgRatonS;
        'D': img:=imgRatonD;
        else img:=imgRatonI;
      end;
    4: img:=imgPortalVerde;
    5:
      if(nivel=3)then
        img:=imgQueso
      else
        img:=imgPortalMorado;
  end;
  //dibujar imagen ocupan toda la casilla
  if(img<>nil)then
    SG.Canvas.StretchDraw(aRect,img.Graphic);
end;

procedure TForm1.Timer1Timer(Sender: TObject);
begin
  if posCamino>S.getDimCamino()then
    begin
      Timer1.Enabled:=false;
      automatico:=false;
      exit;
    end;
  if S.getFilaCamino(posCamino)<R.getfil() then
    direccion:='W'
  else if S.getFilaCamino(posCamino)>R.getfil() then
    direccion:='S'
  else if S.getColCamino(posCamino)<R.getcol() then
    direccion:='A'
  else if S.getColCamino(posCamino)>R.getcol() then
  direccion:='D';
  R.moverA(M,S.getFilaCamino(posCamino),S.getColCamino(posCamino));
  M.mostrar(SG);
  SG.Invalidate;
  Timer2.Enabled:=false;
  Timer2.Enabled:=true;
  if R.getV() then
    begin
      Timer1.Enabled:=false;
      automatico:=false;
      if nivel<3 then
        begin
          PlaySound(PChar(rutaSonidos+'finalnivel.wav'),0,SND_FILENAME or SND_ASYNC);//sondio
          ShowMessage('NIVEL COMPLETADO');
          Inc(nivel);
          cargarNivel();
        end
      else
        begin
          Timer1.Enabled:=false;
          automatico:=false;
          SG.Visible:=false;
          ImgVictoria.Visible:=true;
          ImgVictoria.BringToFront;
          PlaySound(PChar(rutaSonidos+'finalf.wav'),0,SND_FILENAME or SND_ASYNC);//sonido
          ShowMessage('El raton consiguio el quesito uwu...');
          PI:=false;
        end;
      Exit;
    end;
  Inc(posCamino);
end;

procedure TForm1.Timer2Timer(Sender: TObject);
begin
  Timer2.Enabled:=false;
  direccion:='I';
  SG.Invalidate;
end;

procedure TForm1.prepararDatos();
var                       //guardar
  f,c:integer;
begin
  DP.nivel:=nivel;
  DP.fils:=M.getFils();
  DP.cols:=M.getCols();
  // Copiar el contenido de la matriz
  for f:=1 to DP.fils do
    for c:=1 to DP.cols do
      DP.matriz[f,c]:=M.getElem(f,c);
  // Guardar la posición del ratón
  DP.filaMouse:=R.getfil();
  DP.colMouse:=R.getcol();
  DP.valorAnterior:=R.getVA();
end;

procedure TForm1.restaurarDatos();
var                          //cargar datos
  f,c:integer;
begin
  nivel:=DP.nivel;
  M.setFils(DP.fils);
  M.setCols(DP.cols);
  // Restaurar la matriz
  for f:=1 to DP.fils do
    for c:=1 to DP.cols do
      M.setElem(f,c,DP.matriz[f,c]);
  // Restaurar posición y valor anterior del ratón
  R.cargarEstado(DP.filaMouse,DP.colMouse,DP.valorAnterior);
  // Mostrar la partida
  SG.Visible:=true;
  M.mostrar(SG);
  ajustarVictoria();
  Button3.Enabled:=true;
  Button4.Enabled:=true;
  Button6.Enabled:=true;
  PI:=true;
  automatico:=false;
  Timer1.Enabled:=false;
  posCamino:=0;
end;

procedure TForm1.ajustarVictoria();
begin
  ImgVictoria.Left:=SG.Left;
  ImgVictoria.Top:=SG.Top;
  ImgVictoria.Width:=SG.Width;
  ImgVictoria.Height:=SG.Height;
  ImgVictoria.BringToFront;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin             //boton comenzar
  if PI then
    if MessageDlg('¿Desea iniciar una nueva partida?',mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;
  nivel:=1;//comenzara
  cargarNivel();
  PlaySound(PChar(rutaSonidos+'inicio.wav'),0,SND_FILENAME or SND_ASYNC);//somido  iniciar
  PI:=true;//ya se inicio
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  if MessageDlg('¿Desea salir?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    close();
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  if(not PI)then
    begin
      showMessage('primero debes inicar una partida...');
      exit;
    end;
  if(automatico)then
    exit;
  if not S.buscar(M)then
    begin
      showMessage('no se encontro un camino...');
      exit;
    end;
  posCamino:=2;
  automatico:=true;
  Timer1.Enabled:=true;
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  if(not PI)then
    begin
      showMessage('Inicia un partida para guardar...');
      exit;
    end;
  prepararDatos();
  if(P.guardar(DP))then
    showMessage('Partda guardada...');
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
  if(P.cargar(DP))then
    begin
      restaurarDatos();
      showMessage('datos cargados...');
    end;
end;

procedure TForm1.Button6Click(Sender: TObject);
begin
  if(not PI)then
    begin
      showMessage('no se inicio la partida...');
      exit;
    end;
  prepararDatos();
  if(P.guardar(DP))then
    begin
      showMessage('Partida guardada...');
      close;
    end;
end;

end.

