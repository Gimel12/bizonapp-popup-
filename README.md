# Bizon App Pop-up Notification

This repository contains a simple, persistent, and system-wide pop-up notification system for Ubuntu desktops. It is designed to inform users about the Bizon remote control mobile app and provide a direct link to a page with more information.

The pop-up is configured to:
- Appear for **all users** on the machine upon login.
- **Stay on the screen** until the user interacts with it.
- Be **perfectly centered** on the screen.
- Display a clear message with a custom **download icon**.
- Be secure, with files stored in system directories to prevent accidental modification.

![Screenshot](src/bizon_download_icon.png) *(Note: Icon shown, not the full pop-up)*

## Installation

Installation is automated via a single setup script. You will need `git` to clone the repository.

### Step 1: Clone the Repository

Open a terminal and clone this repository to your machine:

```bash
git clone https://github.com/Gimel12/bizonapp-popup-.git
cd bizonapp-popup-
```

### Step 2: Run the Setup Script

The setup script must be run with root privileges to install the necessary dependencies and copy the files to the correct system-wide locations. 

Run the following command:

```bash
sudo bash setup.sh
```

The script will automatically:
1.  Install `zenity` and `xdotool`.
2.  Copy the pop-up script to `/usr/local/bin/`.
3.  Copy the icon to `/usr/share/icons/`.
4.  Copy the autostart file to `/etc/xdg/autostart/`.
5.  Set the correct permissions.

### Step 3: Reboot

Once the setup is complete, simply **reboot your computer** or log out and log back in. The pop-up will now appear automatically for any user who logs in.

## Uninstallation

To remove the pop-up system, you can run the following command:

```bash
sudo rm /usr/local/bin/bizon-popup /usr/share/icons/bizon_download_icon.png /etc/xdg/autostart/bizon-popup-autostart.desktop
```
