program animerenamer;

uses
  System.StartUpCopy,
  FMX.Forms,
  anirema in 'anirema.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
