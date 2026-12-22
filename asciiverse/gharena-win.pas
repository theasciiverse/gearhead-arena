{ Asciiverse: the Windows start program, gharena.exe at the top of the
  archive. What asciiverse/gharena does on Unix: the game reads its data
  folders from the current folder, so it changes into lib\ and starts
  lib\gharena.exe there. Settings and saves go to %APPDATA%\gharena
  (the game's first argument names its settings folder). }
program gharenawin;
{$mode objfpc}{$H+}
uses SysUtils;
var
	here, cfg: String;
	args: array of String;
	i: Integer;
begin
	here := ExtractFilePath( ParamStr(0) );
	cfg := GetEnvironmentVariable( 'APPDATA' );
	if cfg = '' then cfg := GetUserDir();
	cfg := IncludeTrailingPathDelimiter( cfg ) + 'gharena';
	if ParamCount() > 0 then cfg := ParamStr(1);
	SetLength( args, 1 );
	args[0] := cfg;
	for i := 2 to ParamCount() do begin
		SetLength( args, Length( args ) + 1 );
		args[ High( args ) ] := ParamStr(i);
	end;
	ChDir( here + 'lib' );
	ExitCode := ExecuteProcess( here + 'lib' + PathDelim + 'gharena.exe', args, [] );
end.
