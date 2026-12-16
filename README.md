# Proyecto Sample Superstore | Análisis exploratorio
## Descripción del proyecto
En este proyecto analizo los datos de ventas de un e-commerce a partir del dataset Sample Superstore, obtenido de Kaggle, en el cual reemplacé los estados originales por provincias argentinas.
Utilizo MySQL para organizar, limpiar y analizar los datos, con el objetivo de conocer el comportamiento de las ventas y de los clientes, y obtener información útil para la toma de decisiones.

## Problema de negocio
La empresa necesita conocer el comportamiento de sus ventas, identificar a sus clientes de mayor valor y evaluar la demanda de sus productos.

## Objetivos
Analizar los datos de ventas para mejorar las decisiones comerciales, la gestión del stock y la relación con los clientes.

Objetivos específicos
- Identificar los cinco clientes que generan mayores ingresos.
- Analizar la evolución mensual de las ventas.
- Detectar los tres productos menos vendidos.
- Clasificar las categorías de productos según su cantidad de pedidos.

## Dataset
- Fuente: Kaggle.
- Cantidad de registros: 4.449.
- Datos: clientes, pedidos, productos, cantidades e importes de venta.
- Adaptacion: reemplazo de los estados originales por provincias argentinas simuladas.

## Herramientas utilizadas
- MySQL.
- MySQL Workbench.
- Archivos CSV.
- GitHub.

## Estructura de la base de datos
La base de datos está formada por cuatro tablas:

- clientes: información de los clientes y sus segmentos.
- pedidos:fechas de compra y envio, tipo de envio y provincia.
- productos: informacion de los productos, categorias y subcategorias.
- detalle_pedidos: productos incluidos en cada pedido, cantidades e importes de venta.

### Relaciones entre las tablas
- Un cliente puede realizar varios pedidos (1:N).
- Un pedido puede contener varios productos (N:M).
- Un producto puede formar parte de varios pedidos.

La tabla detalle_pedidos funciona como tabla intermedia entre pedidos y productos.

### Diagrama entidad-relación (DER)
<img width="1240" height="768" alt="image" src="https://github.com/user-attachments/assets/5b20b730-5a75-4783-8743-e6861b025a74" />

## Limpieza y preparación de los datos

Antes del analisis, prepare el dataset siguiendo estos pasos pasos:
- Reemplazo de los estados originales por provincias argentinas.
- Traduccin de los nombres de las columnas.
- Corrección de los identificadores de productos.
- Verificacion de los tipos de datos.
- Identificación de valores nulos en columnas importantes.
- Importacion del CSV a una tabla auxiliar.
- distribucion de los datos en cuatro tablas.
- Verificacion de los registros importados.

## Resultados del análisis
Resultado 1. Top 5 clientes por gasto total:
Sean Miller fue el cliente que más dinero gastó, con un importe total de 24.195,65, seguido por Tom Ashbrook, con 13.716,46.
Representa aproximadamente un 76 % más que el segundo cliente del ranking.
<img width="662" height="541" alt="image" src="https://github.com/user-attachments/assets/376b5d66-16e9-40df-9761-98c74fac4a2c" />

Resultado 2. Ventas totales por mes
Durante el año 2014, septiembre fue el mes con mayores ventas, con un total de 46.543,13, seguido por noviembre, con 41.304,64.
Febrero fue el mes con menores ventas, con un total de 1.279,88.
<img width="682" height="640" alt="Screenshot 2026-12-16 110223" src="https://github.com/user-attachments/assets/5583bbf6-08f7-49f0-90f3-54664b99297d" />

Resultado 3. Productos menos vendidos
Los tres productos registraron una sola unidad vendida.
<img width="725" height="446" alt="image" src="https://github.com/user-attachments/assets/b560e36c-9364-4a25-94b1-0601b65e80fc" />

Resultado 4. Ranking de pedidos por categoría
La categoría con mayor cantidad de pedidos fue Office Supplies (artículos de oficina), seguida por Furniture (muebles) y Technology (tecnología).
- Office Supplies: 1.645 pedidos.
- Furniture: 776 pedidos.
- Technology: 691 pedidos.
<img width="707" height="521" alt="image" src="https://github.com/user-attachments/assets/23582f9b-6ba7-46bf-b9f6-8d1b2a35db0c" />

Estos 4 resultados, nos permiten analizar lo siguiente: 
Identificar a los clientes que más compran permite ofrecerles beneficios, descuentos y promociones para incentivar futuras compras.
Planificar promociones durante los meses de menores ventas y preparar el stock para los meses de mayor demanda.
Conocer cuáles son los productos con menor demanda permite evaluar precios, realizar promociones y evitar la acumulación de stock.
Tambien permite conocer las categorías con mayor demanda.

## Conclusiones
A partir del análisis pude identificar los clientes que más gastan, los meses con mayores y menores ventas, los productos menos vendidos y las categorías con mayor cantidad de pedidos.
Estos resultados pueden ayudar a la empresa a tomar mejores decisiones, planificar promociones, organizar el stock y ofrecer beneficios a sus principales clientes.

## Instrucciones para ejecutar el proyecto
1. Descargar los archivos del repositorio.
2. Abrir MySQL Workbench.
3. Habilitar `LOCAL INFILE` para permitir la importación del CSV.
4. Modificar la ruta del archivo CSV en `estructura.sql` según su ubicación en la computadora.
5. Ejecutar `estructura.sql` para crear la base de datos, las tablas e importar los datos.
6. Ejecutar `analisis.sql` para obtener los resultados de las consultas.
