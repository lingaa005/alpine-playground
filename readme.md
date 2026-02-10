# Alpine Playground 🏔️

A lightweight vulnerable lab environment built using **Alpine Linux** inside a container.
This project is designed for **CTF events, penetration testing practice, and cybersecurity workshops**.

Participants interact with a minimal web server that contains multiple hidden paths, misconfigurations, and discovery‑based vulnerabilities — all exposed through a single open port.

---

## 🎯 Purpose

The goal of this lab is to teach:

* Reconnaissance (Nmap scanning)
* Directory brute‑forcing
* Robots.txt enumeration
* Hidden panels discovery
* Backup file discovery
* Basic web exploitation workflow

It is intentionally simple so beginners can learn **how attackers think step‑by‑step**.

---

## 🧱 Architecture

```
Player → Port 80 → Alpine Container → Busybox HTTP Server → Vulnerable Pages
```

Only **ONE port** is open to simulate a realistic challenge environment.
All vulnerabilities exist inside the web layer.

---

## 📂 Project Structure

```
.
├── Dockerfile
├── start.sh
└── www/
    ├── index.html
    ├── login.html
    ├── hidden-panel.html
    ├── robots.txt
    └── backup/
        └── index.html
```

---

## 🚀 Running the Lab (Docker / Podman)

### 1️⃣ Build Image

```
docker build -t alpine-playground .
```

OR

```
podman build -t alpine-playground .
```

### 2️⃣ Run Container

```
docker run -d -p 8080:80 --name playground alpine-playground
```

OR

```
podman run -d -p 8080:80 --name playground alpine-playground
```

Now open:

```
http://localhost:8080
```

---

## 🧪 Example Player Workflow

Participants typically solve the lab like this:

1. Scan the target

```
nmap -A <target-ip>
```

2. Enumerate directories

```
dirsearch -u http://<target-ip>
```

3. Read robots.txt

4. Discover hidden panel

5. Find backup files

6. Capture flags

---

## 🏁 Use in Events

Perfect for:

* College workshops
* Beginner CTF competitions
* Cybersecurity demos
* Networking labs

You can deploy multiple containers each with different hints.

---

## ⚠️ Disclaimer

This project is intentionally vulnerable and must be used **ONLY in controlled lab environments**.
Do NOT expose to the public internet without isolation.

---

## 👨‍🏫 Teaching Tip

Give students only an IP address — no instructions.
Let them explore and think like real attackers.

---

Happy Hacking! 🔐
