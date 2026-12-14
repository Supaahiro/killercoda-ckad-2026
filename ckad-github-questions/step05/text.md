# Q5 - Build an image and save a tarball

In `/root/app-source` there is a `Dockerfile`.

1. Build the image `my-app:1.0`
2. Save it as a tarball at `/root/my-app.tar`

Use `podman` (or `docker` if present). If `podman` is not found yet, it is still being installed: check `/var/log/ckad-podman-install.log` and wait a moment.

<details><summary>Solution</summary>

```
cd /root/app-source
podman build -t my-app:1.0 .
podman save -o /root/my-app.tar my-app:1.0
ls -lh /root/my-app.tar
```
</details>
