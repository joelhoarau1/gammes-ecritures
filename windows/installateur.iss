; Installateur Windows de « Gammes d'écriture cycle 3 »
; Compilé automatiquement par .github/workflows/installateur.yml (Inno Setup 6).
; Installation par utilisateur, sans droits d'administrateur. L'application s'ouvre
; dans une fenêtre Microsoft Edge dédiée et fonctionne sans connexion.

[Setup]
AppId={{8C2E5B7A-4F1D-4C59-9E0B-6A3D1F2C7B41}
AppName=Gammes d'écriture cycle 3
AppVersion={#Version}
AppPublisher=Joël Hoarau
AppPublisherURL=https://github.com/joelhoarau1/gammes-ecritures
DefaultDirName={localappdata}\Programs\GammesEcritureCycle3
DefaultGroupName=Gammes d'écriture cycle 3
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
OutputDir=..\sortie
OutputBaseFilename=Gammes-ecriture-Installation
SetupIconFile=icone.ico
UninstallDisplayIcon={app}\icone.ico
UninstallDisplayName=Gammes d'écriture cycle 3
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "fr"; MessagesFile: "compiler:Languages\French.isl"

[Tasks]
Name: "bureau"; Description: "Créer un raccourci sur le Bureau"

[Files]
Source: "..\site\index.html"; DestDir: "{app}"; Flags: ignoreversion
Source: "icone.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "Lancer.cmd"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\Gammes d'écriture cycle 3"; Filename: "{app}\Lancer.cmd"; WorkingDir: "{app}"; IconFilename: "{app}\icone.ico"; Flags: runminimized
Name: "{autodesktop}\Gammes d'écriture cycle 3"; Filename: "{app}\Lancer.cmd"; WorkingDir: "{app}"; IconFilename: "{app}\icone.ico"; Flags: runminimized; Tasks: bureau

[Run]
Filename: "{app}\Lancer.cmd"; Description: "Ouvrir Gammes d'écriture maintenant"; Flags: postinstall nowait skipifsilent runminimized shellexec
