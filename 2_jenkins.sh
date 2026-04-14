# 1. Update and install Java 21 (recommended over 17 now)
sudo apt update
sudo apt install -y fontconfig openjdk-21-jre-headless
java -version

# 2. Add Jenkins GPG key (2026 key - updated!)
sudo mkdir -p /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key

# 3. Add Jenkins repo
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] \
  https://pkg.jenkins.io/debian-stable binary/" | \
  sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

# 4. Install Jenkins
sudo apt update
sudo apt install -y jenkins

# 5. Start and enable
sudo systemctl start jenkins
sudo systemctl enable jenkins

# 6. Open firewall
sudo ufw allow 8080

# 7. Get initial admin password
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
