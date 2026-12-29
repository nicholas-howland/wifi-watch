# Wifi Watch
Simple project to watch for new hosts that join the network. Uses ICMP ping messages to detect new hosts and displays them in a slick web interface. Also lists hostname and mac address if the watcher is on the same network.

<img width="1812" height="768" alt="wifi-watch-p1" src="https://github.com/user-attachments/assets/3c5f2860-59b0-4113-925c-0f89aa2d6afe" />

## Motivations
I created this project as part of my home network monitoring suite. This project started out as an experiment to see what devices were on my network and to help out a friend who was worried about neighbors stealing their wifi. I ended up improving my ability to work with AI and leverage my understanding of networks and protocols in order to create a viable solution.

## Notes
This applicaiton runs on flask and is only designed for small to medium networks and home networks. It relies on arp tables which are only accurate for the hosts on the local network. Devices are identified by MAC address only. If mac randomization is used by devices that join the network this can be misleading, for example if a new device joins the network that uses mac randomization over time it may appear that a new device joins the network every couple days when it is not the case.

Using DHCP leases to determine what new devices have joined the network recently is a good idea however it would require that either the device running the server be given access to the DHCP server logs, DHCP servers vary in how they can be accessed, if they have api's, and their logging features, I have decided that is not a suitable approach for this particular project but it is good to keep in mind.

By default the application will scan the network every 15 seconds which should catch a majority of the wireless devices that connect.

## Future Development
- Using NMAP to scan currently connected devices to determine what kind of device it is would be interesting and good for IoT device monitoring and fingerprinting.
- Pulling hostnames from devices and adding them to the database for better host identification

## Running the Application
Simply download the git repository, change the variubles in the `run.sh` file to fit the local network you are on and then run it. This will not install the applicaiton and is just for demonstration purposes.

## Installation of the Application
Installation of this application should be done with care, as it scans the network that was configured in its service, this could lead to at the minimum a less than friendly exchange of words with an administrator. Where should this be installed? Maybe a rasbperry pi with an attached screen, maybe an old laptop, really anything that has a wifi card and a screen.


## Updates
| Date | Description |
| - | - |
| 12/29/2026 | Updated installation script so that it prompts the user for a network block to monitor. Also added picture of working product |
