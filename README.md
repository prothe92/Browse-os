# Browse-os (SwitchOS)

A small simulated operating system that runs in your terminal. It has a fake filesystem, a
command shell, and two built-in games — Pong and Snake — drawn with ASCII characters.

Everything lives in one file, `AtruegamersOS.cpp`, and it has no dependencies beyond the C++
standard library.

## Build

```bash
g++ -std=c++17 -O2 AtruegamersOS.cpp -o switchos
```

On Linux or macOS the terminal code uses `termios`; on Windows it uses `windows.h` and
`conio.h`, so it compiles on all three.

## Run

```bash
./switchos
```

You should see:

```
Welcome to SwitchOS!
Type 'help' for a list of commands.
goodgamer@SwitchOS:
```

## Commands

| Command | What it does |
| --- | --- |
| `help [command]` | List commands, or show detail on one |
| `ls` | List files in the simulated filesystem |
| `create <name> "<content>"` | Create a file with content |
| `read <name>` | Print a file's contents |
| `del <name>` | Delete a file |
| `whoami` | Show the current user |
| `pong` | Play text Pong (`W`/`S` and arrow keys, `q` quits) |
| `snake` | Play text Snake (`WASD`, `q` quits) |
| `exit` | Leave the shell |

## Running it in an online compiler

Online compilers like [OnlineGDB](https://www.onlinegdb.com/) create their own `main.cpp`.
Delete that default file before pasting `AtruegamersOS.cpp`, otherwise you get two `main`
functions and the build fails.

## Notes

- Files exist only in memory; they vanish when you exit.
- The games need a real terminal. They don't render meaningfully in a pipe or a web preview
  without terminal support.
- The README's long-standing invitation stands: fork it and add Doom.
