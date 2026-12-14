#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
mkdir -p /root/app-source
cat > /root/app-source/Dockerfile <<'DOCKERFILE'
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
DOCKERFILE
cat > /root/app-source/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head><title>My App v1.0</title></head>
<body><h1>Welcome to My App v1.0</h1></body>
</html>
HTML
