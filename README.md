# DeviceName Tool

**DeviceName Tool** is a lightweight Windows utility designed to customize selected device identification fields displayed in Windows system BIOS information.

### Features
- Customize selected BIOS identification fields.
- Automatically apply the configured name at system startup.
- Administrator privilege handling.
- Simple command-line interface.
- Remove customization and restore the original values after restarting.

### Requirements
- Windows operating system.
- Administrator privileges.
- Windows CMD and PowerShell.

### Usage
1. Download `DeviceName.bat`.
2. Run it as administrator.
3. Choose an option:
   - `1` – Set a new device name.
   - `2` – Remove the customization.
4. Restart your computer when removing the customization.

### Disclaimer
This tool modifies selected Windows registry values under the BIOS information registry key. It does not change the actual hardware model, firmware, BIOS configuration, or manufacturer's serial number.

Use at your own risk. Test in a controlled environment before deployment.

### Author
**Asaed Dughman**

### License
MIT License
