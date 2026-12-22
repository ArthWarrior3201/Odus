[Setup]
AppId=ArthWarrior3201.Odus
AppName=Odus
AppVersion=1.2
DefaultDirName={localappdata}\Programs\Odus
DefaultGroupName=Odus
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=Odus-Setup
Compression=lzma2
SolidCompression=yes
UninstallDisplayName=Odus

[Files]
Source: "..\dist\Odus\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Odus"; Filename: "{app}\Odus.exe"; WorkingDir: "{userdocs}"
Name: "{autodesktop}\Odus"; Filename: "{app}\Odus.exe"; WorkingDir: "{userdocs}"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

[Run]
Filename: "{app}\Odus.exe"; WorkingDir: "{userdocs}"; Description: "Open Odus"; Flags: postinstall nowait skipifsilent
