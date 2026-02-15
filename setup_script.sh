#!/bin/bash
# OCI Web Server Automation Script
# Author:  Ayush Roy
# Description: Updates system, installs Apache, and deploys a custom landing page.

# 1. Update the OS
sudo yum update -y

# 2. Install Apache HTTP Server
sudo yum install httpd -y

# 3. Open the Firewall for Port 80
sudo firewall-cmd --permanent --add-port=80/tcp
sudo firewall-cmd --reload

# 4. Create a Custom Index Page
echo '<html>
<head><title>Oracle ACE Demo</title></head>
<body>
<h1>Success! Deployed on Oracle Cloud Infrastructure.</h1>
<p>This instance was configured using automation scripts.</p>
</body>
</html>' | sudo tee /var/www/html/index.html

# 5. Start and Enable the Server
sudo systemctl start httpd
sudo systemctl enable httpd
