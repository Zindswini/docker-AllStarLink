# NOTE: Host needs to run `setsebool -P container_manage_cgroup true`

FROM debian:12
STOPSIGNAL SIGKILL

# Make sure system is up to date
RUN apt update && apt upgrade -y
#RUN apt install -y wget systemd
RUN apt install -y wget


# Add ASL Repository
WORKDIR /tmp
RUN wget https://repo.allstarlink.org/public/asl-apt-repos.deb12_all.deb
RUN dpkg -i asl-apt-repos.deb12_all.deb
RUN apt update && apt install -y asl3 allmon3 asl3-update-nodelist

ENTRYPOINT ["/usr/bin/bash"]
#ENTRYPOINT /usr/lib/systemd/systemd
