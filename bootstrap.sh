#!/bin/bash
exec > /var/log/bootstrap.log 2>&1
dnf update -y
dnf install -y git nginx curl

curl -fsSL https://rpm.nodesource.com/setup_22.x | bash -
dnf install -y nodejs
npm install -g pm2

cd /opt
git clone https://github.com/your-org/MERN-BookStore.git
cd MERN-BookStore/backend
npm install

cat <<'EOV' >/opt/MERN-BookStore/backend/.env
PORT=1000
URI=mongodb+srv://admin:yourpassword@voice-assistant.f3uem.mongodb.net/?appName=voice-assistan
EOV

pm2 start app.js --name mern-backend
pm2 save

systemctl enable nginx
systemctl start nginx
