Set shell = CreateObject("WScript.Shell")

baseDir = CreateObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName)

' Backend
shell.Run "cmd /c cd /d """ & baseDir & "\backend"" && npm run dev", 0, False

' Frontend
shell.Run "cmd /c cd /d """ & baseDir & "\frontend"" && npm run dev", 0, False

WScript.Sleep 8000

' Electron
shell.Run "cmd /c cd /d """ & baseDir & "\electron"" && npm run electron", 0, False
