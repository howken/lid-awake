# lid-awake

Keeps your Mac awake for a while after closing the lid.

Close the lid and the Mac keeps running in Low Power Mode, so long-running work
survives the walk from your desk to a meeting room. If the lid is still closed
after an hour on battery, it goes to sleep as usual.

## Behaviour

| Event | What happens |
|---|---|
| Lid closes | Stays awake; Low Power Mode is turned on for battery |
| Lid closed for one hour on battery | Goes to sleep |
| Battery below 10 % while closed | Goes to sleep at once |
| Lid closed on AC power | Timer is paused; the hour starts when you unplug |
| Lid opens | Previous power mode is restored, timer resets |

## Install

```sh
sudo ./install.sh
```

This installs a root LaunchDaemon (`local.lid-awake`) running
`/usr/local/libexec/lid-awake`. It logs to `/var/log/lid-awake.log`.

To remove it and return to stock lid behaviour:

```sh
sudo ./install.sh uninstall
```

## Configuration

Set in `local.lid-awake.plist`, then run the installer again.

| Variable | Default | Meaning |
|---|---|---|
| `LID_AWAKE_SECONDS` | `3600` | Time to stay awake on battery with the lid closed |
| `LID_AWAKE_MIN_BATTERY` | `10` | Battery percentage below which it sleeps at once |

## Caveats

- It works by holding `pmset disablesleep 1`, which also turns off idle sleep
  and the Apple menu's Sleep item while the lid is open. The display still
  turns off and locks as usual.
- The Mac is fully awake in a closed bag for up to an hour. Low Power Mode
  limits the heat but does not remove it.
- If the daemon is killed without a chance to clean up, `disablesleep` stays
  on until launchd restarts it. `sudo pmset -a disablesleep 0` resets it by hand.

Tested on a MacBook Pro (Apple silicon) with macOS 27.

## License

GPL-3.0, see [LICENSE](LICENSE).

## Kuddfort Studios

This project is part of Kuddfort Studios. The studio overview and the list of all apps is in
[`gamestudio/docs/apps.md`](https://github.com/howken/gamestudio/blob/main/docs/apps.md).
