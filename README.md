# DeviceName Tool

**DeviceName Tool** is a lightweight Windows utility designed to customize selected system identification information through Windows Registry settings, providing greater control over how certain device details are displayed to software applications.

The tool focuses on Windows device identification customization and basic system information privacy.

## Features

- **Device Name Customization:** Customize selected system identification fields.
- **Device Information Privacy:** Modify selected registry-based identification values to customize the information exposed through supported Windows interfaces.
- **Automatic Startup:** Automatically apply the configured customization at system startup.
- **Administrator Privileges:** Built-in administrator privilege handling.
- **Simple CLI Interface:** Easy-to-use command-line interface.
- **Customization Removal:** Remove applied registry modifications.

## Requirements

- Windows operating system.
- Administrator privileges.
- Windows Command Prompt (CMD).
- Windows PowerShell.

## Usage

1. Download `DeviceName.bat`.
2. Run the script as Administrator.
3. Select the desired operation:
   - `1` – Set a custom device identification name.
   - `2` – Remove the applied customization.
4. Follow the on-screen instructions.

A system restart may be required for changes to take effect.

## Technical Details

DeviceName Tool works by modifying selected Windows Registry values associated with system and motherboard identification information.

These modifications may affect how certain applications retrieve or display device information through supported Windows interfaces.

**Important:** The tool does not modify the physical motherboard, firmware, BIOS/UEFI data, hardware serial numbers, or the underlying SMBIOS information. Applications that access hardware information directly may still retrieve the original values.

## Disclaimer

This project is provided for educational and system customization purposes.

- Registry modifications may affect how some applications identify the device.
- Not all hardware identification information can be hidden or customized through Windows Registry.
- The tool does not guarantee anonymity or complete hardware identity protection.
- Use at your own risk.
- Testing in a controlled environment is recommended before deployment.

## Author

**Asaed Dughman**

## License

MIT License
