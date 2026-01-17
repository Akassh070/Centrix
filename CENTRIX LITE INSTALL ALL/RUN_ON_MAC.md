# How to Run CentrixLite on Mac

## Quick Summary

CentrixLite is a Windows application (.exe file). To run it on Mac, you need Wine or a Windows Virtual Machine.

## Option 1: Install Wine (Free, but may have compatibility issues)

### Step 1: Install Wine

Open Terminal and run:

```bash
brew install --cask wine-stable
```

(You'll need to enter your Mac password)

### Step 2: Install Rosetta 2 (if on Apple Silicon)

```bash
softwareupdate --install-rosetta --agree-to-license
```

### Step 3: Try Running the App

```bash
cd "/Users/akashyadav/Downloads/CENTRIX LITE INSTALL ALL/DATA/Install Folder/CentrixLite"
wine CentrixLite.exe
```

**Note:** Wine may have issues with:

- Microsoft Access databases (.mdb files)
- DLL dependencies
- Database connections

## Option 2: Use Windows Virtual Machine (RECOMMENDED - Best Compatibility)

### Using VirtualBox (Free)

1. **Download VirtualBox:**

   - Visit: https://www.virtualbox.org/wiki/Downloads
   - Download "OS X hosts" version

2. **Download Windows:**

   - Get Windows 10/11 ISO from Microsoft website
   - Or use existing Windows license

3. **Create Virtual Machine:**

   - Open VirtualBox
   - Click "New"
   - Name: "Windows for CentrixLite"
   - Type: Microsoft Windows
   - Version: Windows 10 (64-bit) or Windows 11
   - Memory: 4096 MB (4 GB)
   - Hard disk: 50 GB

4. **Install Windows:**

   - Start the VM
   - Select Windows ISO when prompted
   - Follow Windows installation wizard

5. **Install CentrixLite:**

   - Transfer the "CENTRIX LITE INSTALL ALL" folder to the VM
   - Follow the Windows installation guide
   - Install in this order:
     - CentrixSys.exe
     - CentrixLite411-01setup.exe
     - CentrixliteDataV401.exe

6. **Run CentrixLite:**
   - Launch from Windows Start Menu
   - Full compatibility guaranteed!

### Using Parallels Desktop (Paid, $99/year - Easiest)

1. Download Parallels Desktop from: https://www.parallels.com/
2. Install Parallels
3. Create Windows VM (Parallels will guide you)
4. Install CentrixLite inside Windows VM
5. Run seamlessly!

## Option 3: Use Your Windows Laptop (EASIEST)

Since you mentioned you have a Windows laptop, the easiest solution is:

1. Copy the "CENTRIX LITE INSTALL ALL" folder to your Windows laptop
2. Follow the Windows installation guide
3. Run natively on Windows (100% compatibility)

## Current Status

✅ Application file found: CentrixLite.exe (7.6 MB)
✅ File type confirmed: Windows PE32 executable
⚠️ Wine installation requires administrator password
⚠️ Wine compatibility with this app is uncertain (database issues likely)

## Recommendation

**Best Option:** Use your Windows laptop for native installation
**Second Best:** Use VirtualBox (free) with Windows VM
**Last Resort:** Try Wine (may not work due to database dependencies)

## Troubleshooting

If Wine doesn't work:

- Database (.mdb) files may not be accessible
- DLL dependencies may be missing
- Use Windows VM instead

If you need help with any step, let me know!
