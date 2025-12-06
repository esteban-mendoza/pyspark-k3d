import time

from pyspark.sql import SparkSession

spark = SparkSession.builder \
    .appName("k8s-pyspark-demo") \
    .getOrCreate()

spark.read\
  .option("header", "true")\
  .csv("/data/retail-data/all/online-retail-dataset.csv")\
  .repartition(2)\
  .selectExpr("instr(Description, 'GLASS') >= 1 as is_glass")\
  .groupBy("is_glass")\
  .count()\
  .collect()

time.sleep(600)

spark.stop()
