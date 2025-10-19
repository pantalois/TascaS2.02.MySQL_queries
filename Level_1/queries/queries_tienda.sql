-- -------------------
-- Start of querys for 'tienda'
-- -------------------

USE tienda;

-- 1 List the name of all the products in the table 'producto'

SELECT nombre
FROM producto;

-- 2 List the name and the price of all the products in the table 'producto'

SELECT nombre, precio
FROM producto;

-- 3 List all the columns from the table 'producto'

SELECT *
FROM producto;

-- 4 List the name of the products, the price converted to euros and the price converted to dollars

SELECT
	nombre,
    precio,
    TRUNCATE(precio * 1.184, 2)
FROM producto;

-- 5 List the names of the products, the price in euros and the price in dollars using the alias 'nom de producto, euros, dòlars'

SELECT
	nombre AS 'nom de producto',
    precio AS 'euros',
    TRUNCATE(precio * 1.184, 2) AS 'dòlars'
FROM producto;

-- 6 List the names and prices of the products in the table 'producto'. Transform the names to uppercase

SELECT
	UPPER(nombre) AS 'NOMBRE',
    precio
FROM producto;

-- 7 List the names and prices of the products in the table 'producto'. Transform the names to lowercase
	
    SELECT
	LOWER(nombre) AS 'nombre',
    precio
FROM producto;

-- 8 List the name of all the manufacturers  in one column, and in another column capitalize the first two characters of the

SELECT
  nombre,
  UPPER(LEFT(nombre, 2)) AS dos_primeras_mayus
FROM fabricante;

-- 9 Lists the names and prices of all the products in the product table, rounding the price value.

SELECT
	nombre,
    ROUND(precio) AS 'precio redondeado'
FROM producto;

-- 10 Lists the names and prices of all products in the product table, truncating the price value to display it without any decimal places.

SELECT 
	nombre,
    TRUNCATE(precio, 0) AS 'precio sin decimales'
FROM producto;

-- 11  List the code of the manufacturers that have products in the product table.

SELECT codigo_fabricante
FROM producto;

-- 12 List the code of the manufacturers that have products in the product table, eliminating codes that appear repeatedly.

SELECT DISTINCT(codigo_fabricante)
FROM producto;

-- 13 List the names of the manufacturers in ascending order.

SELECT nombre
FROM fabricante
ORDER BY nombre ASC;

-- 14 List the names of the manufacturers in descending order.

SELECT nombre
FROM fabricante
ORDER BY nombre DESC;

-- 15 Lists the names of the products sorted, first, by name in ascending order and, second, by price in descending order.

SELECT 
	nombre,
    precio
FROM producto
ORDER BY 
	nombre ASC,
    precio DESC;

-- 16 Returns a list with the first 5 rows of the manufacturer table.

SELECT *
FROM fabricante
LIMIT 5;

-- 17 Returns a list with 2 rows starting from the fourth row of the manufacturer table. The fourth row must also be included in the response.

SELECT *
FROM fabricante

LIMIT 2 OFFSET 3;

-- -------------------
-- End of querys for 'tienda'
-- -------------------
