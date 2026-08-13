## seatunnel engine

1. local
./bin/seatunnel.sh --config ./config/v2.streaming.conf.template -m local -d

2. hybrid
./bin/seatunnel-cluster.sh -d
./bin/stop-seatunnel-cluster.sh

tail -200f logs/seatunnel-engine-server.log

3. seperated
./bin/seatunnel-cluster.sh -d -r master
./bin/seatunnel-cluster.sh -d -r worker

./bin/stop-seatunnel-cluster.sh

tail -200f logs/seatunnel-engine-master.log
tail -200f logs/seatunnel-engine-worker.log

http://127.0.0.1:8080/ui/ 

## seatunnel web

sh bin/seatunnel-backend-daemon.sh start

sh bin/seatunnel-backend-daemon.sh stop


http://127.0.0.1:8801/ui/ 

username: admin, 
password: admin



##########################
kubectl create ns seatunnel

kubectl create configmap seatunnel-config \
  --from-file=hazelcast-master.yaml \
  --from-file=hazelcast-worker.yaml \
  --from-file=hazelcast-client.yaml \
  --from-file=seatunnel.yaml \
  --from-file=log4j2.properties \
  --from-file=log4j2_client.properties \
  --namespace=seatunnel


kubectl apply -f seatunnel-master.yaml -n seatunnel
kubectl apply -f seatunnel-worker.yaml -n seatunnel

kubectl apply -f seatunnel-master-service.yaml -n seatunnel
kubectl apply -f seatunnel-worker-service.yaml -n seatunnel

kubectl apply -f seatunnel-master-hpa.yaml -n seatunnel
kubectl apply -f seatunnel-worker-hpa.yaml -n seatunnel



kubectl delete -f seatunnel-master.yaml -n seatunnel
kubectl delete -f seatunnel-worker.yaml -n seatunnel

kubectl delete -f seatunnel-master-service.yaml -n seatunnel
kubectl delete -f seatunnel-worker-service.yaml -n seatunnel

kubectl delete -f seatunnel-master-hpa.yaml -n seatunnel
kubectl delete -f seatunnel-worker-hpa.yaml -n seatunnel
