# PySpark and Spark SQL in Google Colab

# !pip install -q pyspark
# !wget -q https://raw.githubusercontent.com/mwaskom/seaborn-data/master/diamonds.csv

from pyspark.sql import SparkSession

spark = SparkSession.builder.appName("BSAN726").getOrCreate()

# Explore the diamonds data (public seaborn-data file)
df = spark.read.csv("diamonds.csv", header=True, inferSchema=True)
print("Rows:", df.count())
df.printSchema()
df.describe("carat", "price").show()
df.groupBy("cut").count().orderBy("count", ascending=False).show()

# Spark SQL on a temporary view (schema on read: no table to create first)
df.createOrReplaceTempView("diamonds")
spark.sql("""
    SELECT cut, COUNT(*) AS num_diamonds, ROUND(AVG(price), 2) AS avg_price
    FROM diamonds
    GROUP BY cut
    ORDER BY avg_price DESC
""").show()

# Schema on read pitfall: without type information, every column is text,
# so a revenue column sorts alphabetically instead of by value.
# The fix: strip "$", commas and spaces, then cast to a number.
# (Run on your own copy of a revenue file with a text column named RevenueMil.)
def sort_revenue(path, view="Companies"):
    companies = spark.read.csv(path, header=True)
    companies.printSchema()
    companies.createOrReplaceTempView(view)
    spark.sql(f"""
        SELECT Company,
               CAST(REGEXP_REPLACE(RevenueMil, '[$, ]', '') AS DOUBLE) AS RevenueMil_Num
        FROM {view}
        ORDER BY RevenueMil_Num DESC
    """).show(5)
