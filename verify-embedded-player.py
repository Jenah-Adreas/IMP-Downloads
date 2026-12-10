# AI-assisted: verify the actual helper payload before exposing an app update.
from pathlib import Path
import zipfile
helper=Path('imp-ps2-player.exe').read_bytes()
assert helper[:2]==b'MZ'
executables=[]
for name in ['IMP-Windows-x64.zip','IMP-Windows-x64-app.zip']:
    with zipfile.ZipFile(name) as archive:
        assert archive.testzip() is None
        executable=archive.read('IMP.exe')
        assert executable[:2]==b'MZ'
        assert helper in executable, f'{name} is missing the verified embedded PS2 player'
        executables.append(executable)
assert executables[0]==executables[1], 'Full and compact app binaries differ'
print('Both archives contain the same app with the verified PS2 player embedded.')
