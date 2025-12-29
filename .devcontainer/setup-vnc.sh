#!/bin/bash
set -e

echo "Installing desktop environment..."
sudo apt-get update
sudo apt-get install -y cinnamon-desktop-environment dbus-x11 x11-xserver-utils wget

echo "Installing KasmVNC..."
wget -q https://github.com/kasmtech/KasmVNC/releases/download/v1.3.2/kasmvncserver_jammy_1.3.2_amd64.deb
sudo apt-get install -y ./kasmvncserver_jammy_1.3.2_amd64.deb

echo "Configuring VNC..."
mkdir -p ~/.vnc
cat <<EOF > ~/.vnc/xstartup
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
exec cinnamon-session &
EOF
chmod +x ~/.vnc/xstartup

echo "Setting VNC password..."
echo -e "vncpassword\nvncpassword\n" | vncpasswd

echo "Starting VNC server..."
vncserver-kasm -select-product KasmVNC -m localhost :1 -select-port 8443

echo "======================================"
echo "✅ VNC READY"
echo "🌐 Open this link:"
echo "➡️ https://\$CODESPACE_NAME-8443.app.github.dev"
echo "🔑 Password: vncpassword"
echo "======================================"
