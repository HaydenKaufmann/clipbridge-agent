# ClipBridge agent

Downloads of the ClipBridge desktop agent: a small program that sets your computer's
clipboard from the ClipBridge dongle, sends it back to your phone when you ask, and
answers the app's "is it running?" check.

The easiest way to install it is from the ClipBridge app: open **Computer Setup** and tap
**Install agent**. The dongle opens a terminal and types one of these lines for you.

**macOS and Linux**

```sh
curl -fsSL https://raw.githubusercontent.com/HaydenKaufmann/clipbridge-agent/main/install.sh | sh
```

**Windows (PowerShell)**

```powershell
irm https://raw.githubusercontent.com/HaydenKaufmann/clipbridge-agent/main/install.ps1 | iex
```

Each installer downloads the latest release for your computer, checks it against the
release's `SHA256SUMS`, installs it for your user only (no administrator rights) and
starts it now and at every login:

| | Installed to | Starts at login with |
|---|---|---|
| macOS | `~/.local/bin/clipbridge-agent` | a LaunchAgent (`~/Library/LaunchAgents/com.clipbridge.agent.plist`) |
| Linux | `~/.local/bin/clipbridge-agent` | an autostart entry (`~/.config/autostart/clipbridge-agent.desktop`) |
| Windows | `%LOCALAPPDATA%\ClipBridge\clipbridge-agent.exe` | the `Run` key under `HKCU` |

On Linux your user needs to be able to open serial ports; if the installer says so, run
`sudo usermod -aG dialout $USER` and log in again.

Run the installer again to update. To remove it:

```sh
clipbridge-agent uninstall      # then delete the file above
```

The agent's source lives in the main ClipBridge repository; this repository only holds
the installers and the release builds.
