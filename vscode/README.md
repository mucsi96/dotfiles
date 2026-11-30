## Terminal dictation

With dictation available in VS Code and **Terminal Dictation Controls 0.2.0 or
newer** installed, focus the terminal running OpenCode and press **Ctrl+Alt+D**.
Wait for the start beep and red stop icon before speaking. With the Windows overlay
visible and the terminal focused, press **Enter** to stop and insert the transcript.
That Enter is consumed by VS Code, not sent to OpenCode. Wait for the final text,
review it, then press Enter again to submit. Use the toolbar stop button if the
overlay is hidden or terminal focus has moved. Use the test VSIX until 0.2.0 is published.

The binding in `User/keybindings.json` calls `terminalDictationControls.start`
only when `terminalDictationInProgress` and `terminalDictationControlsStarting`
are false. Ctrl+Alt+D is start-only; Enter-to-stop is supplied by the extension
after startup completes. `User/settings.json` routes the start command to VS Code
rather than the terminal application.

For an existing Windows installation, merge this start keybinding and the
`terminal.integrated.commandsToSkipShell` entries, `sendKeybindingsToShell: false`,
and both recording sound settings into the matching files in
`%APPDATA%\Code\User`. Preserve existing entries. Configure the local Windows
VS Code client even when using Remote - SSH; no microphone setup is needed on
the remote Linux host. These bindings control VS Code terminal dictation, not
Windows voice typing or Copilot voice chat.
Remove any older Ctrl+Alt+D binding for `terminalDictationControls.stop`.

### Recording sounds

`User/settings.json` enables VS Code's built-in beeps with:

```json
{
  "accessibility.signals.voiceRecordingStarted": {
    "sound": "on"
  },
  "accessibility.signals.voiceRecordingStopped": {
    "sound": "on"
  }
}
```

The start beep indicates built-in dictation is ready. The stop beep means
recording has stopped; final transcription may still be finishing. If they are
inaudible, check VS Code's volume in the system mixer and the selected audio output.

### Visible recording controls

The [Terminal Dictation Controls extension](https://marketplace.visualstudio.com/items?itemName=mucsi96.terminal-dictation-controls)
adds a microphone button when idle, a loading indicator during startup/model
preparation, and a red stop square after startup completes. It appears in the Terminal toolbar and terminal
editor tabs, outside the full-screen terminal display used by OpenCode.

Install **Terminal Dictation Controls** by **mucsi96** from the Extensions view
on the local Windows VS Code client, including when connected via Remote - SSH.
It requires VS Code 1.132 or newer with working terminal dictation.

For a local desktop VS Code CLI:

```bash
code --install-extension mucsi96.terminal-dictation-controls
```

`install.js` also includes the published extension in its installation list.
Ctrl+Alt+D uses the extension's startup tracking alongside VS Code's native
session/model-preparation state. The red stop button can remain during final
transcription after the stop beep. The status bar can stay
hidden. The extension supplies Enter-to-stop for its visible overlay; keep the
start binding above for Ctrl+Alt+D. Source, releases, and publishing are maintained in the dedicated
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
