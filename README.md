# MyTunnel

**Simple SSH tunnel manager for Linux**

## Dependencies

- **RPM:** `gtk2`, `openssh`, `sshpass`, `systemd`
- **DEB:** `libgtk2.0-0`, `openssh-client`, `sshpass`, `systemd`

**Configuration files:** ~/.config/mytunnel

![](./Screenshot3.png)

## About

MyTunnel is a simple graphical SSH tunnel manager for Linux.

It allows you to create and manage SSH local port forwarding to access services running on a remote server.

For example, MyTunnel can be used to securely access the **3x-ui web panel** hosted on a remote VPS without exposing the panel port to the public Internet.

The application establishes an SSH connection and forwards a local port to the remote service. You can then access the panel through your local web browser.

MyTunnel manages the SSH tunnel through a systemd user service. The service is automatically enabled for startup at boot when you click **Start** and disabled when you click **Stop**. No manual systemd configuration is required.

Connection settings are straightforward and intuitive. No additional instructions are required — simply fill in the connection fields and start the tunnel.

**Security note:** SSH credentials are stored locally. Make sure your configuration directory is accessible only to your user account.

**Quick SSH Access**

Use the terminal button next to the SSH port to open an SSH terminal session directly to your VPS. This is especially useful for the initial login, allowing you to quickly change the default root password without manually entering long and hard-to-read passwords in external SSH clients such as PuTTY.

**Useful information:** [Accessing the 3x-ui panel through an SSH tunnel (Russian)](https://github.com/AKotov-dev/SReality/blob/main/doc/hide_3x-ui.md)
