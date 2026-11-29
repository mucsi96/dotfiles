## Terminal dictation

With dictation available in VS Code, focus the terminal running OpenCode and
press **Ctrl+Alt+Space** to start listening. Press it again to stop and insert
the transcript, then review it and press Enter to submit.

The bindings in `User/keybindings.json` select the start or stop command using
`terminalDictationInProgress`. The stop binding remains available if focus moves
while recording. `User/settings.json` routes both commands to VS Code rather
than the terminal application.

For an existing Windows installation, merge these two keybindings and the
`terminal.integrated.commandsToSkipShell` entries into the matching files in
`%APPDATA%\Code\User`. Preserve existing entries. Configure the local Windows
VS Code client even when using Remote - SSH; no microphone setup is needed on
the remote Linux host. These bindings control VS Code terminal dictation, not
Windows voice typing or Copilot voice chat.

### Visible recording controls

The [Terminal Dictation Controls extension](https://marketplace.visualstudio.com/items?itemName=mucsi96.terminal-dictation-controls)
adds a microphone button when idle and a red stop square while VS Code reports
terminal dictation active. It appears in the Terminal toolbar and terminal
editor tabs, outside the full-screen terminal display used by OpenCode.

Install **Terminal Dictation Controls** by **mucsi96** from the Extensions view
on the local Windows VS Code client, including when connected via Remote - SSH.
It requires VS Code 1.132 or newer with working terminal dictation.

For a local desktop VS Code CLI:

```bash
code --install-extension mucsi96.terminal-dictation-controls
```

`install.js` also includes the published extension in its installation list.
Ctrl+Alt+Space still works; the buttons follow VS Code's real dictation context,
including preparation/finalization and automatic stops. The status bar can stay
hidden. The extension does not assign keyboard shortcuts automatically; keep the
bindings above. Source, releases, and publishing are maintained in the dedicated
[terminal-dictation-controls repository](https://github.com/mucsi96/terminal-dictation-controls).

## Installing a font without admin right.

For this you can use any File Icon Theme or Product Icon Theme

Go to the extension JSON definition file (under `%USERPROFILE%\.vscode\extensions`) and add the following
```
  "fonts": [
    {
      "id": "Dank Mono",
      "src": [
        {
          "path": "./DankMono-Regular.otf",
          "format": "opentype"
        }
      ],
      "weight": "normal",
      "style": "normal"
    },
    {
      "id": "Dank Mono",
      "src": [
        {
          "path": "./DankMono-Italic.otf",
          "format": "opentype"
        }
      ],
      "weight": "normal",
      "style": "italic"
    }
  ],
```

Place the fonts next to this file.

Enable the font in settings using
```
  "editor.fontFamily": "Dank Mono",
  "editor.fontLigatures": true,
  "editor.renderWhitespace": "none"
```
