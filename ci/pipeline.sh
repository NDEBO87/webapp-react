#!/bin/bash
# Usage : pipeline.sh build|deploy|test <dossier_source> <numero_build>
set -euo pipefail
ACTION=$1; SRC=$2; TAG=$3
IMAGE="webapp-react:$TAG"
case "$ACTION" in
  build)
    docker build --build-arg BUILD_NUMBER="$TAG" -t "$IMAGE" "$SRC"
    echo "Transfert de l'image dans Minikube..."
    minikube image load "$IMAGE" ;;
  deploy)
    sed "s|IMAGE_PLACEHOLDER|$IMAGE|" "$SRC/k8s/deployment.yaml" | kubectl apply -f -
    kubectl rollout status deployment/webapp-react --timeout=600s
    kubectl get pods -l app=webapp-react ;;
  test)
    URL="http://$(minikube ip):30080"
    PAGE=$(curl -fsS "$URL")
    echo "$PAGE" | grep 'id="root"'
    echo "Page OK sur $URL (build #$TAG)" ;;
esac
