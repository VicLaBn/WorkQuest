Option Explicit
Dim fso, shell, root, python, script, result
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
root = fso.GetParentFolderName(WScript.ScriptFullName)
python = root & "\.venv\Scripts\pythonw.exe"
script = root & "\src\startup.py"
If Not fso.FileExists(python) Or Not fso.FileExists(script) Then
  MsgBox "WorkQuest files or virtual environment not found. Run Launch-Debug.bat for troubleshooting.", 16, "WorkQuest"
  WScript.Quit 1
End If
shell.CurrentDirectory = root
On Error Resume Next
result = shell.Run(Chr(34) & python & Chr(34) & " " & Chr(34) & script & Chr(34), 0, False)
If Err.Number <> 0 Then MsgBox "WorkQuest could not launch. Run Launch-Debug.bat for troubleshooting.", 16, "WorkQuest"
