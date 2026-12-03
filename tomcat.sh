yum install java-21-amazon-corretto -y
wget https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.122/bin/apache-tomcat-9.0.122.tar.gz
tar -zxvf apache-tomcat-9.0.122.tar.gz
sed -i '56  a\<role rolename="manager-gui"/>' apache-tomcat-9.0.122/conf/tomcat-users.xml
sed -i '57  a\<role rolename="manager-script"/>' apache-tomcat-9.0.122/conf/tomcat-users.xml
sed -i '58  a\<user username="tomcat" password="admin@123" roles="manager-gui, manager-script"/>' apache-tomcat-9.0.122/conf/tomcat-users.xml
sed -i '59  a\</tomcat-users>' apache-tomcat-9.0.122/conf/tomcat-users.xml
sed -i '56d' apache-tomcat-9.0.122/conf/tomcat-users.xml
sed -i '21d' apache-tomcat-9.0.122/webapps/manager/META-INF/context.xml
sed -i '22d'  apache-tomcat-9.0.122/webapps/manager/META-INF/context.xml
sh apache-tomcat-9.0.122/bin/startup.sh


cat > /root/apserver.sh <<'EOF'
#!/bin/bash

set -e

# Install Java 21
yum install java-21-amazon-corretto -y

# Create application directory
mkdir -p /app
cd /app

# Download Tomcat 9.0.124
wget https://downloads.apache.org/tomcat/tomcat-9/v9.0.124/bin/apache-tomcat-9.0.124.tar.gz

# Extract Tomcat
tar -zxvf apache-tomcat-9.0.124.tar.gz

# Configure Tomcat Manager roles and user
sed -i '/<\/tomcat-users>/i\
<role rolename="manager-gui"/>\
<role rolename="manager-script"/>\
<user username="tomcat" password="CHANGE_THIS_TO_A_STRONG_PASSWORD" roles="manager-gui,manager-script"/>' apache-tomcat-9.0.124/conf/tomcat-users.xml

# Make Tomcat scripts executable
chmod +x apache-tomcat-9.0.124/bin/*.sh

# Start Tomcat
cd /app/apache-tomcat-9.0.124
./bin/startup.sh

echo "Tomcat installation completed successfully!"
EOF
