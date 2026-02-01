# Bijisawit Terminal - Installation Guide

Bijisawit is a simple, fast, and lightweight terminal emulator for X, forked from [st (simple terminal)](https://st.suckless.org/).

---

## Requirements

### Build Dependencies
```bash
# Debian/Ubuntu
sudo apt-get install build-essential libx11-dev libxft-dev

# Arch Linux
sudo pacman -S base-devel libx11 libxft

# Fedora/RHEL
sudo dnf install gcc make libX11-devel libXft-devel
```

---

## Quick Installation

```bash
# Clone repository
git clone https://github.com/levouinse/bijisawit.git
cd bijisawit

# Build and install
make clean
make
sudo make install

# Install desktop entry
sudo cp bijisawit.desktop /usr/share/applications/
sudo update-desktop-database
```

---

## Manual Installation Steps

### 1. Download Source
```bash
git clone https://github.com/levouinse/bijisawit.git
cd bijisawit
```

### 2. Configure (Optional)
```bash
nano config.def.h
```

### 3. Build
```bash
make clean
make
```

### 4. Install
```bash
sudo make install
```

### 5. Install Desktop Entry
```bash
sudo cp bijisawit.desktop /usr/share/applications/
sudo chmod 644 /usr/share/applications/bijisawit.desktop
sudo update-desktop-database
```

---

## Usage

### Launch Terminal
```bash
bijisawit
```

### With Options
```bash
bijisawit -f "Mono:size=14"        # Custom font
bijisawit -t "My Terminal"         # Custom title
bijisawit -e bash                  # Execute command
bijisawit -g 80x24                 # Custom geometry
```

### Command Line Options
```
-a              Disable alternate screens
-c class        Set window class
-f font         Set font
-g geometry     Set window geometry
-n name         Set window instance name
-o file         Write I/O to file
-T title        Set window title
-t title        Set window title
-e command      Execute command
-v              Print version
```

---

## Keyboard Shortcuts

### Copy & Paste
- `Ctrl+Shift+C` - Copy selection
- `Ctrl+Shift+V` - Paste from clipboard
- `Ctrl+Shift+Y` - Paste from primary selection

### Font Size
- `Ctrl+Shift+PageUp` - Increase font size
- `Ctrl+Shift+PageDown` - Decrease font size
- `Ctrl+Shift+Home` - Reset font size

### Printing
- `Ctrl+Print` - Toggle printer
- `Shift+Print` - Print screen
- `Print` - Print selection

---

## Customization

Edit `config.def.h` and rebuild:

```bash
nano config.def.h
make clean && make
sudo make install
```

### Common Customizations

**Font:**
```c
static char *font = "JetBrains Mono:size=12";
```

**Colors:**
```c
static const char *colorname[] = {
    "black", "red3", "green3", "yellow3",
    "blue2", "magenta3", "cyan3", "gray90",
    ...
};
```

**Border:**
```c
static int borderpx = 5;
```

**Cursor:**
```c
static unsigned int cursorshape = 2; // 2=Block, 4=Underline, 6=Bar
```

---

## Uninstallation

```bash
cd bijisawit
sudo make uninstall
sudo rm /usr/share/applications/bijisawit.desktop
sudo rm -rf /usr/share/terminfo/b/bijisawit*
```

---

## Troubleshooting

### Terminal Not Found
```bash
which bijisawit
export PATH=$PATH:/usr/local/bin
```

### Terminfo Issues
```bash
cd bijisawit
sudo tic -sx bijisawit.info
infocmp bijisawit-256color
```

### Font Not Found
```bash
fc-list | grep -i mono
sudo apt-get install fonts-liberation
```

### Colors Not Working
```bash
export TERM=bijisawit-256color
echo 'export TERM=bijisawit-256color' >> ~/.bashrc
```

---

## File Locations

### Installed Files
- Binary: `/usr/local/bin/bijisawit`
- Man page: `/usr/local/share/man/man1/bijisawit.1`
- Terminfo: `/usr/share/terminfo/b/bijisawit*` (7 files)
- Desktop: `/usr/share/applications/bijisawit.desktop`

### Source Files
- `bijisawit.c` - Main terminal logic
- `x.c` - X11 interface
- `bijisawit.h` - Header file
- `config.def.h` - Configuration
- `Makefile` - Build script
- `bijisawit.1` - Man page
- `bijisawit.info` - Terminfo
- `README` - Documentation
- `FAQ` - Questions & answers
- `LICENSE` - MIT License

---

## Features

- ✅ Lightweight (104KB binary)
- ✅ Fast & minimal latency
- ✅ 256 colors + true color (24-bit)
- ✅ Unicode UTF-8 support
- ✅ Customizable via config.h
- ✅ Suckless philosophy

---

## Resources

- Man page: `man bijisawit`
- FAQ: See `FAQ` file
- Original st: https://st.suckless.org/
- GitHub: https://github.com/levouinse/bijisawit

---

## Credits

- **Modified by:** sofinco
- **Based on:** st (simple terminal) by suckless.org
- **License:** MIT/X Consortium License

---

**Enjoy Bijisawit Terminal! 🎉**
