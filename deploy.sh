set -e 

NAME="kubernetes-demo-api"
USERNAME="chrisminh"
IMAGE="$USERNAME/kubernetes-demo-api:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image to Docker Hub..."
docker push $IMAGE

echo "Applying Kubernetes manifests..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods status..."
kubectl get pods -l app=kubernetes-demo-api

echo "Getting services status..."
kubectl get services

echo "Fetching the main service..."
kubectl get service $NAME-service