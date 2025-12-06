spark-submit \
  --properties-file ./conf/kube.conf \
  --deploy-mode cluster \
  local:///opt/spark/work-dir/main.py