from pyspark.sql import SparkSession

spark = SparkSession.builder \
    .appName("k8s-pyspark-demo") \
    .getOrCreate()

spark.read\
  .option("header", "true")\
  .csv("/mnt/book/data/retail-data/all/online-retail-dataset.csv")\
  .repartition(3)\
  .selectExpr("instr(Description, 'GLASS') >= 1 as is_glass")\
  .groupBy("is_glass")\
  .count()\
  .collect()

spark.stop()

# spark-submit --properties-file conf/spark.conf main.py