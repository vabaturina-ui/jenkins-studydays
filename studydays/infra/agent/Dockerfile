FROM jenkins/inbound-agent:jdk21
USER root
RUN apt-get update && apt-get install -y python3 python3-venv curl git && rm -rf /var/lib/apt/lists/*
RUN mkdir -p /release && chown jenkins:jenkins /release
USER jenkins
