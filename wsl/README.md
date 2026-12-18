# Ubuntu WSL system update

`update-system.sh` runs an APT update, `dist-upgrade` (keeping existing
configuration files), `autoremove --purge`, `autoclean`, and `snap refresh` when
snapd is available. It never restarts WSL; it reports when a restart is needed.
Output is also appended to `/var/log/update-system.log`.

## Install (in WSL)

```bash
cd ~/dotfiles
sudo install -m 0755 wsl/update-system.sh /usr/local/sbin/update-system
sudo update-system
```

WSL is not always running, so the update is triggered manually, for example at
the start of a working day. Review earlier runs with
`tail -n 50 /var/log/update-system.log`. After a reported restart requirement,
run `wsl --shutdown` in Windows when convenient.
