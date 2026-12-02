# Autoruns

Use Autoruns to review and turn off apps, services, drivers and other entries that start with Windows.

## How to open it

Run **Open Autoruns.cmd**. That starts Autoruns through PowerRun as TrustedInstaller, so entries that normally show Access Denied can be changed.

You can also drag `Autoruns64.exe` onto `PowerRun.exe` for the same elevation.

## Notes

- Hide Microsoft entries in Autoruns before you disable anything, then only turn off what you recognise.
- Turning off the wrong service or driver can break sign-in, networking or devices. If something goes wrong, boot into Safe Mode and re-enable the entry in Autoruns.
