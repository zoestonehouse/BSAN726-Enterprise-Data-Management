// International trade network (2017) in Neo4j

// Load countries as nodes
LOAD CSV WITH HEADERS FROM
'https://raw.githubusercontent.com/KarAnalytics/InternationalTrade2017/main/country_names_with_info_and_latlong.csv' AS row
WITH row WHERE row.Id IS NOT NULL
MERGE (c:Country {ID: row.Id})
SET c.Country = row.Country, c.Continent = row.Continent,
    c.Population = toInteger(row.Population);

// Load trade flows as relationships (exporter -> importer)
LOAD CSV WITH HEADERS FROM
'https://raw.githubusercontent.com/KarAnalytics/InternationalTrade2017/main/edges_trade_2017_simple.csv' AS row
MATCH (c1:Country {ID: row.Source})
MATCH (c2:Country {ID: row.Target})
CREATE (c1)-[:TRADE {YearOfTrade: toInteger(row.Year),
                     TotalExportValue: toFloat(row.export_val),
                     TotalImportValue: toFloat(row.import_val)}]->(c2);

// Check the import
MATCH (c:Country) RETURN count(c) AS CountryNodes;
MATCH ()-[r:TRADE]->() RETURN count(r) AS TradeRelationships;

// Total exports by continent, in billions of dollars
MATCH (a:Country)-[t:TRADE]->(:Country)
RETURN a.Continent AS Continent,
       round(sum(t.TotalExportValue) / 1000000000.0, 2) AS ExportsBillions
ORDER BY ExportsBillions DESC;

// Germany's top 10 export destinations
MATCH (g:Country {Country: 'Germany'})-[t:TRADE]->(p:Country)
RETURN p.Country AS Destination, sum(t.TotalExportValue) AS ExportValue
ORDER BY ExportValue DESC
LIMIT 10;

// South American countries that import from both Brazil and Argentina
MATCH (b:Country {Country: 'Brazil'})-[:TRADE]->(c:Country)<-[:TRADE]-(a:Country {Country: 'Argentina'})
WHERE c.Continent = 'South America'
RETURN DISTINCT c.Country AS ImportsFromBoth
ORDER BY ImportsFromBoth;

// List property names (this is how I found that the name is stored in "Country", not "name")
CALL db.propertyKeys();

// Number of countries that import from the United States
MATCH (c1:Country)-[:TRADE]->(c2:Country)
WHERE c1.Country = 'United States'
RETURN count(DISTINCT c2.Country) AS ImportersFromUS;
