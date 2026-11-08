#define AppVersion "0.2.0"
[Setup]
AppId={{F9F76161-930B-4F57-B528-4D242AB3F221}
AppName=ALTGR FIX
AppVersion={#AppVersion}
AppPublisher=ALTGR FIX
AppComments=Blokada AltGr + lewy klik w aplikacji ChatGPT. Ctrl + klik pozostaje dostępny.
DefaultDirName={localappdata}\Programs\ALTGR FIX
DefaultGroupName=ALTGR FIX
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
DisableProgramGroupPage=yes
DisableWelcomePage=no
WizardStyle=modern
SetupIconFile=..\assets\altgr-fix.ico
UninstallDisplayIcon={app}\ALTGR FIX.exe
OutputDir=..\..\builds\0.2.0
OutputBaseFilename=ALTGR-FIX-Setup-0.2.0
Compression=lzma2
SolidCompression=yes
CloseApplications=yes
RestartApplications=no
VersionInfoVersion=0.2.0.0
VersionInfoDescription=Instalator ALTGR FIX
[Languages]
Name: "polish"; MessagesFile: "compiler:Languages\Polish.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"
[Tasks]
Name: "autostart"; Description: "Uruchamiaj ALTGR FIX po zalogowaniu do Windows"; Flags: checkedonce
Name: "startmenu"; Description: "Dodaj skrót do menu Start"; Flags: checkedonce
[Files]
Source: "..\..\builds\0.2.0\ALTGR FIX.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\assets\altgr-fix.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\ChatGPT-ClickGuard.ahk"; DestDir: "{app}\source"; Flags: ignoreversion
Source: "..\AutoHotkey-LICENSE.txt"; DestDir: "{app}\source"; Flags: ignoreversion
Source: "..\Source-Information.txt"; DestDir: "{app}\source"; Flags: ignoreversion
[Icons]
Name: "{userprograms}\ALTGR FIX"; Filename: "{app}\ALTGR FIX.exe"; Tasks: startmenu
[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "ALTGR FIX"; ValueData: """{app}\ALTGR FIX.exe"""; Flags: uninsdeletevalue; Tasks: autostart
[Run]
Filename: "{app}\ALTGR FIX.exe"; Description: "Uruchom ALTGR FIX"; Flags: nowait postinstall skipifsilent
[UninstallRun]
Filename: "{app}\ALTGR FIX.exe"; Parameters: "--stop"; RunOnceId: "StopAltGrFix"; Flags: runhidden waituntilterminated skipifdoesntexist
[Code]
function PrepareToInstall(var NeedsRestart: Boolean): String;
var ExitCode: Integer; ExistingApp: String;
begin
  Result := '';
  ExistingApp := ExpandConstant('{app}\ALTGR FIX.exe');
  if FileExists(ExistingApp) then
    if not Exec(ExistingApp, '--stop', '', SW_HIDE, ewWaitUntilTerminated, ExitCode) then
      Result := 'Nie można zatrzymać uruchomionej poprawki ALTGR FIX.';
end;