kubectl create ns seatunnel

kubectl create configmap seatunnel-config \
  --from-file=hazelcast-master.yaml \
  --from-file=hazelcast-worker.yaml \
  --from-file=hazelcast-client.yaml \
  --from-file=seatunnel.yaml \
  --from-file=log4j2.properties \
  --namespace=seatunnel



kubectl apply -f seatunnel-pvc.yaml -n seatunnel
kubectl apply -f seatunnel-master-pvc.yaml -n seatunnel

kubectl apply -f seatunnel-master.yaml -n seatunnel
kubectl apply -f seatunnel-worker.yaml -n seatunnel

kubectl apply -f seatunnel-master-service.yaml -n seatunnel
kubectl apply -f seatunnel-worker-service.yaml -n seatunnel
kubectl apply -f seatunnel-master-external-service.yaml -n seatunnel

kubectl apply -f seatunnel-worker-hpa.yaml -n seatunnel

