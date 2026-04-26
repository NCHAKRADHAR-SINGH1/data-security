#!/bin/bash

# Download and setup Tomcat if not already present
if [ ! -d "tomcat" ]; then
  echo "Downloading Tomcat 9.0..."
  wget -q https://archive.apache.org/dist/tomcat/tomcat-9/v9.0.70/bin/apache-tomcat-9.0.70.tar.gz
  tar -xzf apache-tomcat-9.0.70.tar.gz
  mv apache-tomcat-9.0.70 tomcat
  rm apache-tomcat-9.0.70.tar.gz
fi

# Copy application to Tomcat webapps
mkdir -p tomcat/webapps/edm
cp -r . tomcat/webapps/edm/ --exclude=tomcat --exclude=bin --exclude=.git --exclude=Procfile --exclude=system.properties

# Get the port from environment variable (Railway sets PORT)
PORT=${PORT:-8080}

# Update server.xml with correct port
sed -i "s/port=\"8080\"/port=\"${PORT}\"/g" tomcat/conf/server.xml

# Set JAVA_HOME and start Tomcat
export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
cd tomcat/bin
chmod +x catalina.sh
./catalina.sh run
