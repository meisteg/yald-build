# Yet Another Linux Distro

## Build

### Dependencies

[kas](https://kas.readthedocs.io) is used to build yald. To install `kas`:

```bash
$ pipx install kas
```

### Start the Build

```bash
$ git clone https://github.com/meisteg/yald-build.git
$ cd yald-build
$ kas-container build kas/yald-x86-64.yaml
```

### Build with CVE check enabled

```bash
$ kas-container build kas/yald-x86-64.yaml:kas/cve.yaml
```

## Run on QEMU

Development image:

```bash
$ kas-container --runtime-args "--net=host --device=/dev/kvm" shell kas/yald-x86-64.yaml -c "../layers/meta-bootc/meta-bootc/scripts/run-bootc-qemu.sh yald-image-dev slirp kvm"
```

Production image:

```bash
$ kas-container --runtime-args "--net=host --device=/dev/kvm" shell kas/yald-x86-64.yaml -c "../layers/meta-bootc/meta-bootc/scripts/run-bootc-qemu.sh yald-image-prod slirp kvm"
```

To connect to the running target from the host, use:

```bash
$ ssh -p 2222 root@localhost
```

To copy files to the target, you can use `scp`. For example:

```bash
scp -P 2222 <filename> root@localhost:~
```

To quit QEMU, enter `Ctrl-A x`.

## Run on target

Once the image is built, the bootable image is in the `build/tmp/deploy/images/yald-x86-64` directory.

Under Linux, insert a USB flash drive or SD card (depending on what the target machine requires).  Use `bmaptool` to copy the image to it.  Before the image can be flashed onto the drive, it should be un-mounted. Some Linux distros may automatically mount a USB drive when it is plugged in. Using device `/dev/sdX` as an example, find all mounted partitions:

```bash
$ mount | grep sdX
```

and un-mount those that are mounted, for example:

```bash
$ umount /dev/sdX1
$ umount /dev/sdX2
```

Now copy the wic image for the desired target onto the flash drive. Using `bmaptool` is recommended as it is much faster than `dd`:

```bash
$ sudo bmaptool copy build/tmp/deploy/images/yald-x86-64/yald-image-dev-yald-x86-64.rootfs.wic.zst /dev/sdX
```

This will give you a bootable device.  Insert the device into the target and power on.
