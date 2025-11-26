# 🐳 go-container  
### *A minimal container runtime built from scratch in Go using Linux namespaces*

`go-container` is an educational, minimalistic container runtime implemented in **Go**.  
It demonstrates how real container engines (like Docker, containerd, or runc) work **under the hood**, by leveraging low-level Linux features:

- **Linux namespaces** (`UTS`, `PID`, `Mount`)
- **Process isolation**
- **Custom root filesystem (`rootfs`)**
- **Chroot-based filesystem separation**
- **A full Linux development environment inside macOS via Docker Compose**

This project is designed for learning, experimentation, and showcasing Go + low-level systems knowledge.

---

## 🚀 Features

✔️ Create new Linux namespaces (UTS namespace implemented)  
✔️ Isolated process execution  
✔️ Custom root filesystem generated from Alpine  
✔️ Full Linux environment for development on macOS  
✔️ Live iterative development (host ↔ container bind mount)  
✔️ Ready-to-extend architecture (PID namespace, mount namespace, cgroups, pivot_root, etc.)

---

## 📂 Project Structure

```
go-container/
├── Dockerfile              # Multi-stage build for rootfs + Go dev image
├── docker-compose.yml      # Linux development environment for macOS
├── ROOT_FOR_CONTAINER/     # Custom root filesystem (auto-generated)
├── main.go                 # Minimal container runtime in Go
├── go.mod
└── go.sum
```

- The **Dockerfile** builds a rootfs using Alpine and sets up the Go dev image  
- The **docker-compose** file provides a Linux sandbox for development  
- The **Go code** uses namespaces to run processes in isolation  
- The **ROOT_FOR_CONTAINER** directory acts as the fake `/` for the containerized process

---

## 🧰 How to Run

### 1. Clone the repository

```bash
git clone https://github.com/eltoncampos1/go-container
cd go-container
```

### 2. Build the full environment (Go + Linux + rootfs)

```bash
docker compose build
```

### 3. Start the development environment

```bash
docker compose run --service-ports app
```

You’ll enter a real Linux environment inside a container:

```
root@go-ns-dev:/workspace#
```

---

## 🛠️ Running the custom container runtime

Inside the development container:

### Build the runtime:

```bash
go build -o ns .
```

### Run a process inside a new UTS namespace:

```bash
./ns run /bin/bash
```

Inside the isolated namespace:

```bash
hostname
hostname container
hostname
```

You’ll see that the hostname inside the namespace is isolated from the host.

---

## 🧪 Supported Commands

```
./ns run <program> [args...]
```

Examples:

```bash
./ns run bash
./ns run echo Hello
```

---

## 🧠 How It Works (High-Level Overview)

1. Parse command-line arguments  
2. Create a new Linux namespace using:

   ```go
   Cloneflags: unix.CLONE_NEWUTS
   ```

3. Start the target binary inside this namespace  
4. Provide stdin/stdout/stderr passthrough  
5. (Future steps: mount namespace, PID namespace, chroot, rootfs, /proc mount)

This reproduces the first foundational steps of Docker and runc.

---

## 📜 License

MIT — feel free to modify, learn, and experiment.
