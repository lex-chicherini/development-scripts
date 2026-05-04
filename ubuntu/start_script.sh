# sudo bash start_script.sh 123.123.123.123 22
SSH_CLIENT=$1
SSH_PORT=$2

#sshd
cat > /etc/ssh/sshd_config.d/01-gipopo-init.conf <<SSHD_CONFIG_D_ENTRY
Port $SSH_PORT
X11Forwarding no
PrintLastLog yes
ClientAliveInterval 600
PasswordAuthentication no
SSHD_CONFIG_D_ENTRY

systemctl daemon-reload
systemctl restart ssh.socket

#ufw
ufw default deny incoming
ufw default allow outgoing
ufw allow from $SSH_CLIENT to any port $SSH_PORT proto tcp
ufw enable
