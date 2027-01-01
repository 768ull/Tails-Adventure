#ifndef AppVersion
  #define AppVersion "1.0.1"
#endif
#define MyAppName "Tails Adventure"

[Setup]
AppId={{D3224CE8-2B2A-4AF9-89D8-BA51B413E716}
AppName={#MyAppName}
AppVersion={#AppVersion}
AppVerName={#MyAppName} {#AppVersion}
AppPublisher=Tails Adventure Remake contributors
AppPublisherURL=https://github.com/768ull/Tails-Adventure
AppSupportURL=https://github.com/768ull/Tails-Adventure
DefaultDirName={localappdata}\Programs\Tails Adventure
DefaultGroupName=Tails Adventure
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
MinVersion=10.0
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
SetupIconFile=..\..\res\icon.ico
UninstallDisplayIcon={app}\tails-adventure.exe
OutputDir=..\..\build\installer
OutputBaseFilename=Tails-Adventure-Windows-Setup
WizardStyle=modern
Compression=lzma2/ultra64
SolidCompression=yes

[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Criar atalho na área de trabalho"; GroupDescription: "Atalhos adicionais:"; Flags: unchecked

[Files]
Source: "..\..\build\output\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Tails Adventure"; Filename: "{app}\tails-adventure.exe"; WorkingDir: "{app}"
Name: "{autodesktop}\Tails Adventure"; Filename: "{app}\tails-adventure.exe"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\tails-adventure.exe"; Description: "Iniciar Tails Adventure"; Flags: postinstall nowait skipifsilent
