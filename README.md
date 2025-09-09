# Docker Windows C3C

This is a hacky docker container setup so I can test Windows targeted code.

## Setup

1. Copy the `c3c` project into this folder
2. Run `docker-compose up`
3. Open `localhost:8006` and open powershell
4. Map volume mount to drive Z

```
net use Z: \\host.lan\Data
```

5. Run the `update.bat` script - this will copy `c3c` to `C:` and will build and compile
