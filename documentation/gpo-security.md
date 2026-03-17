## GPO Configuration

Group Policy Objects (GPOs) are used to **configure and manage policies centrally** across the domain. They allow administrators to control:

- Operating System settings
- User settings
- Applications from a centralized location (Active Directory Domain Services)

---

### Why GPOs are Useful

Without GPOs, administrative tasks can be **inefficient**:

- **Inefficient:** Manually go to 100 PCs and disable Control Panel access.
- **Efficient:** Create a GPO once and push it to 100 PCs automatically.

---

### Example: Restricting Control Panel Access

I created a GPO named: `GP_Athelte_Lockdown`

This GPO was applied to the **Athletes OU**, preventing users from accessing the Control Panel.

---

### How it Works

1. Create a new GPO in **Group Policy Management Console (GPMC)**.
2. Configure the policy:
   User Configuration → Administrative Templates → Control Panel → Prohibit access to Control Panel and PC settings → Enabled

3. Link the GPO to the target OU (`Athletes`).
4. The policy is automatically applied to all users in that OU.

![GPO Settings Screenshot](../images/control-panel-gpo.png)

---

### Benefits

- Centralized management of user and system policies
- Reduced administrative overhead
- Consistent security and configuration across the domain
