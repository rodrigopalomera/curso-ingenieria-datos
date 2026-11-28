-- Los 10 pedidos más caros
SELECT o_orderkey, o_totalprice
FROM samples.tpch.orders
ORDER BY o_totalprice DESC
LIMIT 10;

-- Clientes con más de 30 pedidos
SELECT o_custkey, count(*) AS pedidos
FROM samples.tpch.orders
GROUP BY o_custkey
HAVING count(*) > 30
ORDER BY pedidos DESC;

--pedidos se hicieron en 1997 con un precio total mayor a 200,000.
SELECT count(*) AS pedidos
FROM samples.tpch.orders
WHERE year(o_orderdate) = 1997
  AND o_totalprice > 200000;

-- calcular columnas nuevas y ponerles nombre con AS
SELECT
  o_orderkey,
  o_totalprice,
  o_totalprice * 0.16 AS impuesto,
  year(o_orderdate)   AS anio
FROM samples.tpch.orders
LIMIT 5;

--Agregaciones
SELECT
  count(*)                  AS pedidos,
  count(DISTINCT o_custkey) AS clientes_con_pedido,
  round(avg(o_totalprice), 2) AS ticket_promedio,
  max(o_orderdate)          AS ultimo_pedido
FROM samples.tpch.orders;

--número de pedidos, la venta total y el ticket promedio redondeado a 2 decimales.
SELECT
  year(o_orderdate)           AS anio,
  count(*)                    AS pedidos,
  sum(o_totalprice)           AS venta_total,
  round(avg(o_totalprice), 2) AS ticket_promedio
FROM samples.tpch.orders
GROUP BY year(o_orderdate)
ORDER BY anio;

--Devuelve solo las filas que tienen pareja en ambas tablas.
SELECT
  o.o_orderkey,
  o.o_totalprice,
  c.c_name
FROM samples.tpch.orders AS o
INNER JOIN samples.tpch.customer AS c
  ON o.o_custkey = c.c_custkey
LIMIT 10;

--WHERE conserva solo las filas que cumplen una condición.

SELECT o_orderkey, o_totalprice, o_orderdate
FROM samples.tpch.orders
WHERE o_totalprice > 400000
  AND o_orderdate >= '1998-01-01';

--CASE crea una columna cuyo valor depende de condiciones, como un "si... entonces":
SELECT
  o_orderkey,
  o_totalprice,
  CASE
    WHEN o_totalprice >= 300000 THEN 'grande'
    WHEN o_totalprice >= 100000 THEN 'mediano'
    ELSE 'chico'
  END AS tamanio
FROM samples.tpch.orders
LIMIT 10;

-- Clientes que nunca han hecho un pedido
SELECT c.c_custkey, c.c_name
FROM samples.tpch.customer AS c
LEFT JOIN samples.tpch.orders AS o
  ON c.c_custkey = o.o_custkey
WHERE o.o_orderkey IS NULL
LIMIT 10;

SELECT
  year(o_orderdate) AS anio,
  o_orderstatus,
  count(*)          AS pedidos,
  sum(o_totalprice) AS venta_total
FROM samples.tpch.orders
GROUP BY year(o_orderdate), o_orderstatus
ORDER BY anio, o_orderstatus;

--nombre, el saldo (c_acctbal) y el segmento de los 10 clientes con mayor saldo
SELECT c_name, c_acctbal, c_mktsegment
FROM samples.tpch.customer
ORDER BY c_acctbal DESC
LIMIT 10;

-- Unir mas de dos tablas y agregar
-- Venta total por región
SELECT
  r.r_name            AS region,
  count(*)            AS pedidos,
  sum(o.o_totalprice) AS venta_total
FROM samples.tpch.orders   AS o
JOIN samples.tpch.customer AS c ON o.o_custkey   = c.c_custkey
JOIN samples.tpch.nation   AS n ON c.c_nationkey = n.n_nationkey
JOIN samples.tpch.region   AS r ON n.n_regionkey = r.r_regionkey
GROUP BY r.r_name
ORDER BY venta_total DESC;

--Muestra los segmentos de mercado cuyo saldo promedio de clientes sea mayor a 4,490. Incluye el número de clientes de cada uno.
SELECT
  c_mktsegment AS segmento_mercado,
  count(*)       AS num_clientes,
  avg(c_acctbal) AS saldo_promedio
FROM samples.tpch.customer
GROUP BY c_mktsegment
HAVING avg(c_acctbal) > 4490;