# SD card sleep guard

An SD card can disconnect during Mac sleep while OpenCloud is writing to it.
The guard asks OpenCloud to quit and tries to unmount the volume before sleep.
If the volume stays mounted, the guard requests a full flush to reduce the
risk of data loss.

Run the guard as a macOS user LaunchAgent. Pass these arguments in order:
the absolute mount path, the absolute OpenCloud executable path, and the
OpenCloud bundle ID.
Keep machine-specific paths and installation outside this repository.

## Constraints

- Check the volume UUID before unmounting. A different card can use the same path.
- Keep disk and process operations off the main queue. Allow sleep after
  20 seconds even if preparation stalls.
- Restore on wake or canceled sleep. Restart OpenCloud only if it was running
  and the volume is ready.
- Keep the source self-contained. The installer compiles the single C file
  with Apple Clang.

## Verification

Run `make check` on macOS with Xcode Command Line Tools and `actionlint`.
This builds the binary and runs the Clang static analyzer and workflow linter.
Use `make clean` to remove the binary.
Do not run the guard or trigger power, disk, or OpenCloud operations during
automated checks.

## Dotfiles

For guard changes, follow `~/airules/chezmoi.md`. Update the release URL and
checksum in the dotfiles at `.chezmoiexternals/sdcard-sleep-guard.toml.tmpl`.
Apply the source and its macOS setup script together. Verify the rebuilt
executable and the `local.sdcard-sleep-guard` LaunchAgent without triggering
sleep.
