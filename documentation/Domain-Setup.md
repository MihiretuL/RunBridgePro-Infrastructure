# RunBridgePro IT Infrastructure

## Domain Setup

RunBridgePro is a platform designed to **connect elite long-distance runners in Africa with professional opportunities abroad**. To support the platform’s internal operations, a Windows Server infrastructure was deployed to manage authentication, resources, and internal services.

---

# 1. Server Installation

The first step was installing **Windows Server** and assigning the hostname:

`RBPRO-DC01`

The internal Active Directory domain was configured as:

`corp.runbridgepro.com`

This domain will serve as the **central identity and resource management system** for the organization.

---

# 2. Network Configuration

Before installing **Active Directory Domain Services (AD DS)**, the network configuration was set to use **static IP addressing** to ensure stability.

The internal network uses the following subnet:
This means:

- **192.168.10** → Network portion  
- **Last 8 bits** → Host addresses  

Total usable hosts: `192.168.10.1 – 192.168.10.254`


---

# 3. Default Gateway

The first available IP address in the network was assigned to the gateway: `192.168.10.1`


This gateway connects the internal network to the router.

---

# 4. IP Address Allocation Strategy

To maintain an organized infrastructure, the following IP ranges were reserved.

### Infrastructure Devices
`192.168.10.2 – 192.168.10.20`


Used for:

- Servers
- Domain Controllers
- Network printers
- Infrastructure services

---

### Client Devices

`192.168.10.21 – 192.168.10.254`

Used for:

- Workstations
- Laptops
- Athletes accessing internal systems
- Employee devices

---

# 5. Domain Controller Configuration

Server:

`RBPRO-DC01`

IP configuration:
IP Address: 192.168.10.10
Subnet Mask: 255.255.255.0
Default Gateway: 192.168.10.1
Preferred DNS: 192.168.10.10
Alternate DNS: 127.0.0.1


The Domain Controller is also responsible for **DNS resolution for the internal domain**.

![DC IP Config](images/DC_ip_config.png)

---

# 6. Workstation Configuration

Workstation:

`RBPRO-WKS01`

Static configuration:
IP Address: 192.168.10.21
Subnet Mask: 255.255.255.0
Default Gateway: 192.168.10.1
Preferred DNS: 192.168.10.10


The workstation’s DNS points to the **Domain Controller**, allowing it to locate domain services.

![Workstation IP Config](images/wks-01_ip_config.png)

---

# 7. Installing Active Directory Domain Services

After the network configuration was complete, **AD DS** was installed on the Domain Controller.

Steps:

1. Install **Active Directory Domain Services**
2. Promote server to **Domain Controller**
3. Create new forest: **corp.runbridgepro.com**


---

# 8. Joining Workstation to the Domain

The workstation **RBPRO-WKS01** was joined to the domain using:
Settings → About → Rename this PC (Advanced)
→ Change
→ Select Domain
→ Enter: corp.runbridgepro.com
→ Authenticate with domain administrator


After authentication, the workstation successfully joined the domain.