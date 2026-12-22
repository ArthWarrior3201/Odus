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
Source: "..\dist\odus.bat"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Odus"; Filename: "{cmd}"; Parameters: "/k ""{app}\odus.bat"""; WorkingDir: "{userdocs}"
Name: "{autodesktop}\Odus"; Filename: "{cmd}"; Parameters: "/k ""{app}\odus.bat"""; WorkingDir: "{userdocs}"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

[Run]
Filename: "{cmd}"; Parameters: "/k ""{app}\odus.bat"""; WorkingDir: "{userdocs}"; Description: "Open Odus"; Flags: postinstall nowait skipifsilent
