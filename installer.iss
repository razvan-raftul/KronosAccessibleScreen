#define Ver GetEnv("VER")

[Setup]
AppId={{5C1D7E42-93AB-4F08-B6D1-7E2C9A40F3B8}
AppName=Kronos Accessible Screen
AppVersion={#Ver}
AppPublisher=Razvan
DefaultDirName={localappdata}\Programs\Kronos Accessible Screen
DefaultGroupName=Kronos Accessible Screen
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
OutputDir=out
OutputBaseFilename=KronosAccessibleScreen-Setup
Compression=lzma2
SolidCompression=yes
CloseApplications=force
UninstallDisplayName=Kronos Accessible Screen

[Files]
Source: "dist\KronosAccessibleScreen\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs ignoreversion

[InstallDelete]
Type: filesandordirs; Name: "{app}\_internal"

[Icons]
Name: "{autodesktop}\Kronos Accessible Screen"; Filename: "{app}\KronosAccessibleScreen.exe"
Name: "{autoprograms}\Kronos Accessible Screen"; Filename: "{app}\KronosAccessibleScreen.exe"

[Run]
Filename: "{app}\KronosAccessibleScreen.exe"; Description: "Pornește Kronos Accessible Screen"; Flags: nowait postinstall skipifsilent
Filename: "{app}\KronosAccessibleScreen.exe"; Parameters: "--actualizat"; Flags: nowait; Check: EAutoUpdate

[Code]
function EAutoUpdate: Boolean;
begin
  Result := Pos('/AUTOUPDATE', Uppercase(GetCmdTail)) > 0;
end;
