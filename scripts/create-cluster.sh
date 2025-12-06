# Delete and recreate cluster with data mount
k3d cluster delete multiserver

k3d cluster create multiserver \
  --servers 3 \
  --volume /Users/jemendoza/Desktop/Study/spark/k8s-py/logs:/mnt/spark-logs@all \
  --volume /Users/jemendoza/Desktop/Study/spark/k8s-py/book:/mnt/book@all \
  --api-port 63257

kubectl apply -f k8s/spark-rbac.yml
kubectl apply -f k8s/spark-logs-pv.yml
kubectl apply -f k8s/spark-data-pv.yml
echo "K3D cluster 'multiserver' created with data mounts."