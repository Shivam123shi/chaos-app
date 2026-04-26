clear
rm -f .bash_history
nano .bashrc
clea
clear
./ai-brain.sh 
nano .bashrc
source ~/.bashrc
echo $GROQ_API_KEY
git rm -r --cached .
nano .gitignore
grep -r "gsk_" .
git add .
git commit -m "Initial commit: AI self-healing cloud system"
git remote add origin https://github.com/Shivam123shi/chaos-app.git
git branch -M main
git push -u origin main
git push -u origin main --force
git rm -r --cached .minikube
git rm --cached minikube-linux-amd64
git rm --cached metrics.txt
nano .gitignore
git add .
git commit -m "Removed heavy and unnecessary files"
rm -rf .git
git init
git add .
git commit -m "Clean project commit"
git remote add origin https://github.com/Shivam123shi/chaos-app.git
git branch -M main
git push -u origin main --force
clear
git rm --cached .bashrc
nano .gitignore
rm -rf .git
git init
git add .
git commit -m "Clean commit without secrets"
git remote add origin https://github.com/Shivam123shi/chaos-app.git
git branch -M main
git push -u origin main --force
clear
tail -f system.log
chmod +x monitor.sh
./monitor.sh & 
chmod +x ai-brain.sh
kubectl port-forward --address 0.0.0.0 service/chaos-service 9091:80 &
kubectl port-forward --address 0.0.0.0 svc/grafana 3000:3000 -n monitoring & 
kubectl port-forward --address 0.0.0.0 svc/prometheus-server 9092:80 -n monitoring &
clear
./chaos.sh
clear
./ai-brain.sh 
clear
chmod +x monitor.sh
./monitor.sh &
chmod +x ai-brain.sh
kubectl port-forward --address 0.0.0.0 service/chaos-service 9091:80 &
kubectl port-forward --address 0.0.0.0 svc/grafana 3000:3000 -n monitoring & 
kubectl port-forward --address 0.0.0.0 svc/prometheus-server 9092:80 -n monitoring & 
clear
./chaos.sh
clear
tail -f system.log
clear
kubectl get nodes
clear
kubectl apply -f chaos-deployment.yaml
kubectl apply -f chaos-service.yaml
chmod +x monitor.sh
./monitor.sh & 
chmod +x ai-brain.sh
kubectl port-forward --address 0.0.0.0 service/chaos-service 9091:80 &
kubectl port-forward --address 0.0.0.0 svc/grafana 3000:3000 -n monitoring &
kubectl port-forward --address 0.0.0.0 svc/prometheus-server 9092:80 -n monitoring &
clear
chmod +x ai-brain.sh
stress --cpu 4 --timeout 120
clear
kubectl port-forward --address 0.0.0.0 service/chaos-service 9091:80 &
kubectl port-forward --address 0.0.0.0 svc/grafana 3000:3000 -n monitoring &
kubectl port-forward --address 0.0.0.0 svc/prometheus-server 9092:80 -n monitoring &
clear
chmod +x monitor.sh
./monitor.sh & 
chmod +x ai-brain.sh
./ai-brain.sh 
clear
stress --cpu 4 --timeout 60
clear
[200~# ~2 GB total
# ~2 GB total
stress --vm 2 --vm-bytes 1G --timeout 120
clear
ps aux | grep port-forward
kill -9 17904
ps aux | grep port-forward
kill -9 17976
kill -9 41707
kill -9 41709
kill -9 17955
clear
ps aux | grep port-forward
clear
kubectl port-forward --address 0.0.0.0 service/chaos-service 9091:80 &
[200~kubectl port-forward --address 0.0.0.0 svc/grafana 3000:3000 -n monitoring & 
kubectl port-forward --address 0.0.0.0 svc/grafana 3000:3000 -n monitoring & 
clear
kubectl port-forward --address 0.0.0.0 svc/prometheus-server 9092:80 -n monitoring & 
clear
stress --vm 2 --vm-bytes 512M --timeout 120
clear
kubectl port-forward --address 0.0.0.0 service/chaos-service 9091:80 &
kubectl port-forward --address 0.0.0.0 svc/grafana 3000:3000 -n monitoring & 
kubectl port-forward --address 0.0.0.0 svc/prometheus-server 9092:80 -n monitoring & 
clear
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/deployment.yaml
kubectl get pods -n kube-system
kubectl get svc -n kube-system
kubectl get pods
kubectl apply -f https://github.com/kubernetes/kube-state-metrics/releases/latest/download/kube-state-metrics.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/cluster-role-binding.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/cluster-role.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/service-account.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/service.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/deployment.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/cluster-role-binding.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/cluster-role.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/service-account.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/service.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/kube-state-metrics/main/examples/standard/deployment.yaml
kubectl get pods
kubectl get svc
clear
kubectl get pods -A | grep kube-state
kubectl get deployment -A | grep kube-state
kubectl describe deployment kube-state-metrics
kubectl delete deployment kube-state-metrics
kubectl delete svc kube-state-metrics
kubectl delete sa kube-state-metrics
kubectl delete clusterrole kube-state-metrics
kubectl delete clusterrolebinding kube-state-metrics
ubuntu@ip-10-0-1-212:~$ kubectl get pods -A | grep kube-state
kube-system   kube-state-metrics-654dfc96-j2jhs                    1/1     Running   0              62s
monitoring    prometheus-kube-state-metrics-978b59b4c-xf694        1/1     Running   8 (36m ago)    4d8h
ubuntu@ip-10-0-1-212:~$ kubectl get deployment -A | grep kube-state
kube-system   kube-state-metrics                  1/1     1            1           4m8s
monitoring    prometheus-kube-state-metrics       1/1     1            1           4d8h
ubuntu@ip-10-0-1-212:~$ kubectl describe deployment kube-state-metrics
Error from server (NotFound): deployments.apps "kube-state-metrics" not found
ubuntu@ip-10-0-1-212:~$ kubectl delete deployment kube-state-metrics
kubectl delete svc kube-state-metrics
kubectl delete sa kube-state-metrics
kubectl delete clusterrole kube-state-metrics
kubectl delete clusterrolebinding kube-state-metrics
Error from server (NotFound): deployments.apps "kube-state-metrics" not found
Error from server (NotFound): services "kube-state-metrics" not found
Error from server (NotFound): serviceaccounts "kube-state-metrics" not found
clusterrole.rbac.authorization.k8s.io "kube-state-metrics" deleted
clusterrolebinding.rbac.authorization.k8s.io "kube-state-metrics" deleted
ubuntu@ip-10-0-1-212:~$ 
clear
kubectl describe deployment kube-state-metrics -n kube-system
kubectl delete pod $(kubectl get pods | grep chaos-app | head -1 | awk '{print $1}')
kubectl delete pod $(kubectl get pods | grep chaos-app | awk '{print $1}')
kubectl get pods
kubectl delete pod $(kubectl get pods | grep chaos-app | awk '{print $1}')
kubectl scale deployment chaos-app --replicas=0
kubectl scale deployment chaos-app --replicas=3
clear
nano mttr.prom
nano ai-brain.sh 
python3 -m http.server 9101 &
exit
clear
python3 -m http.server 9101 &
clear
python3 -m http.server 9101 &
clear
clearclear
clear
lsof -i :9101
kill -9 62156
clear
python3 -m http.server 9101 &
nano prometheus.yml
kubectl rollout restart deployment prometheus-operator
curl http://localhost:9101/mttr.prom
ubuntu@ip-10-0-1-212:~$ curl http://localhost:9101/mttr.prom
127.0.0.1 - - [20/Apr/2026 19:41:43] "GET /mttr.prom HTTP/1.1" 200 -
mttr_seconds 0
kubectl apply -f https://raw.githubusercontent.com/prometheus/pushgateway/master/examples/kubernetes/pushgateway-deployment.yaml
nano pushgateway.yaml
kubectl apply -f pushgateway.yaml
kubectl get pods
kubectl port-forward svc/pushgateway 9091:9091
clear
kubectl expose deployment pushgateway --type=NodePort --port=9091
ubuntu@ip-10-0-1-212:~$ kubectl expose deployment pushgateway --type=NodePort --port=9091
Error from server (AlreadyExists): services "pushgateway" already exists
ubuntu@ip-10-0-1-212:~$ 
kubectl get svc pushgateway
kubectl patch svc pushgateway -p '{"spec": {"type": "NodePort"}}'
kubectl get svc pushgateway
exit
clear
kubectl get svc pushgateway -o wide
kubectl get pods | grep pushgateway
curl http://localhost:9091
curl http://localhost:30648
ubuntu@ip-10-0-1-212:~$ kubectl get svc pushgateway -o wide
NAME          TYPE       CLUSTER-IP     EXTERNAL-IP   PORT(S)          AGE   SELECTOR
pushgateway   NodePort   10.109.95.92   <none>        9091:30648/TCP   12m   app=pushgateway
ubuntu@ip-10-0-1-212:~$ kubectl get pods | grep pushgateway
pushgateway-7d4fc965dc-hsx4b           1/1     Running   0          13m
ubuntu@ip-10-0-1-212:~$ curl http://localhost:9091
curl: (52) Empty reply from server
ubuntu@ip-10-0-1-212:~$ curl http://localhost:30648
curl: (7) Failed to connect to localhost port 30648 after 0 ms: Couldn't connect to server
ubuntu@ip-10-0-1-212:~$ 
kubectl delete deployment pushgateway
kubectl delete svc pushgateway
kubectl create deployment pushgateway --image=prom/pushgateway
kubectl expose deployment pushgateway --type=NodePort --port=9091
kubectl get svc pushgateway
curl http://localhost:30354
curl http://localhost:9091
minikube service pushgateway --url
exit
clear
kubectl port-forward svc/pushgateway 9091:9091
kubectl port-forward pod/pushgateway-7d4fc965dc-hsx4b 9091:9091
kubectl get pods | grep pushgateway5
kubectl port-forward pod/pushgateway-4456cc768-7ws7r 9091:9091
kubectl port-forward pod/pushgateway-54456cc768-7ws7r 9091:9091
kubectl port-forward pod/pushgateway-54456cc768-7ws7r 9091:9091 &
curl http://localhost:9091
clear
echo "mttr_seconds 12" | curl --data-binary @- http://localhost:9091/metrics/job/mttr
curl http://localhost:9091/metrics | grep mttr
exit
http://52.87.1.146:9090
ubuntu@ip-10-0-1-212:~$ kubectl get svc -n monitoring
NAME                                  TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)          AGE
grafana                               NodePort    10.104.34.52    <none>        3000:30593/TCP   4d13h
prometheus-alertmanager               ClusterIP   10.111.83.137   <none>        9093/TCP         4d10h
prometheus-alertmanager-headless      ClusterIP   None            <none>        9093/TCP         4d10h
prometheus-kube-state-metrics         ClusterIP   10.111.251.45   <none>        8080/TCP         4d10h
prometheus-prometheus-node-exporter   ClusterIP   10.99.249.2     <none>        9100/TCP         4d10h
prometheus-prometheus-pushgateway     ClusterIP   10.102.37.115   <none>        9091/TCP         4d10h
prometheus-server                     ClusterIP   10.107.241.38   <none>        80/TCP           4d10h
ubuntu@ip-10-0-1-212:~$
kubectl patch svc prometheus-server -n monitoring -p '{"spec": {"type": "NodePort"}}'
kubectl get svc prometheus-server -n monitoring
exit
clear
kubectl get svc prometheus-server -n monitoring
kubectl port-forward svc/prometheus-server -n monitoring 9090:80
kubectl get svc prometheus-server -n monitoring
curl http://localhost:31252
kubectl describe svc prometheus-server -n monitoring
kubectl patch svc prometheus-server -n monitoring -p '{"spec": {"ports": [{"port": 9090, "targetPort": 9090, "nodePort": 31252}]}}'
clear
clearclear
clear
kubectl get nodes -o wide
curl http://192.168.49.2:31252
minikube ip
curl http://192.168.49.2:31252
kubectl port-forward svc/prometheus-server -n monitoring 9090:80 --address 0.0.0.0
kubectl port-forward svc/prometheus-server -n monitoring 9090:80 --address 0.0.0.0 &
curl http://localhost:9090
curl http://52.87.1.146:9090
ss -tulnp | grep 9090
kubectl port-forward svc/prometheus-prometheus-pushgateway -n monitoring 9091:9091
kubectl port-forward svc/prometheus-prometheus-pushgateway -n monitoring 9094:9091
exit
kubectl port-forward svc/prometheus-prometheus-pushgateway -n monitoring 9094:9091 &
echo "mttr_seconds 12" | curl --data-binary @- http://localhost:9094/metrics/job/mttr
curl http://localhost:9094/metrics | grep mttr
kubectl port-forward svc/prometheus-server -n monitoring 9090:80 --address 0.0.0.0
exit
echo "mttr_seconds 50" | curl --data-binary @- http://localhost:9094/metrics/job/mttr
clear
./monitor.sh &
./chaos.sh
exit
clear
ls
nano prometheus.yml 
clear
minikube start --driver=docker --memory=2500mb --cpus=2
kubectl apply -f chaos-deployment.yaml
kubectl apply -f chaos-service.yaml
chmod +x monitor.sh
./monitor.sh &
chmod +x ai-brain.sh
kubectl port-forward --address 0.0.0.0 service/chaos-service 9091:80 &
kubectl port-forward --address 0.0.0.0 svc/grafana 3000:3000 -n monitoring &
kubectl port-forward --address 0.0.0.0 svc/prometheus-server 9092:80 -n monitoring & 
clear
kubectl get pods -A
clear
kubectl port-forward --address 0.0.0.0 service/chaos-service 9091:80 &
kubectl port-forward --address 0.0.0.0 svc/grafana 3000:3000 -n monitoring &
kubectl port-forward --address 0.0.0.0 svc/prometheus-server 9092:80 -n monitoring & 
clear
chmod +x monitor.sh
./monitor.sh & 
clear
kubectl apply -f chaos-deployment.yaml
kubectl apply -f chaos-service.yaml
chmod +x monitor.sh
./monitor.sh & 
chmod +x ai-brain.sh
kubectl port-forward --address 0.0.0.0 service/chaos-service 9091:80 &
kubectl port-forward --address 0.0.0.0 svc/grafana 3000:3000 -n monitoring & 
kubectl port-forward --address 0.0.0.0 svc/prometheus-server 9092:80 -n monitoring &
clear
chmod +x monitor.sh
./monitor.sh &
kubectl port-forward --address 0.0.0.0 service/chaos-service 9091:80 &
clear
ls
nano ai-brain.sh 
model_inference.py
scp lstm_model.h5 ubuntu@YOUR_EC2_IP:~
scp scaler.save ubuntu@YOUR_EC2_IP:~
from google.colab import files
files.download("lstm_model.h5")
files.download("scaler.save")
from google.colab import files
clear
ls
python3 model_inference.py
nano model_inference.py
python3 model_inference.py
sudo apt update
sudo apt install python3-pip -y
clear
pip3 install numpy pandas tensorflow joblib
sudo apt update
sudo apt install python3-venv -y
clear
python3 -m venv myenv
source myenv/bin/activate
pip install numpy pandas tensorflow joblib
python model_inference.py
clear
nano model_inference.py
python model_inference.py
pip install scikit-learn
python model_inference.py
nano ai-brain.sh
clear
bash ai-brain.sh
clear
nano ai-brain.sh
bash ai-brain.sh
clear
nano ai-brain.sh 
bash ai-brain.sh
clear
nano ai-brain.sh 
bash ai-brain.sh
yes > /dev/null &
bash ai-brain.sh
killall yes
