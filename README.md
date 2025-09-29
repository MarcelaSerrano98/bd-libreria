# 📚 Base de Datos - Tienda de Libros

Se diseña una base de datos para una tienda de libros. La base de datos debe permitir el registro y gestión de libros, autores, clientes, pedidos y transacciones de compra. Se crea un diagrama UML E-R que represente la estructura de la base de datos y entregar una documentación detallada que explique las decisiones de diseño, las relaciones entre las tablas y las restricciones impuestas.
Permite manejar **libros, clientes, pedidos, autores y transacciones**.

## 📊 Contenido
- `esquema.png` → Diagrama UML E-R
- `libreria_lau.sql` → Script SQL con tablas y relaciones
- `documentacion.pdf` → Documento con explicación del diseño

## 🗂️ Tablas principales
- **libros**: Creacion de un libro con título, ISBN único, precio, stock, editorial, categoría
- **categorias**: crear las categorias para los libros
- **editoriales**: crear las editoriales para los libros
- **autores**: creacion de los autores con nombre, fecha nacimiento
- **autores_libros**: se crea una relacion  entre autores y libros
- **clientes**: creacion de un cliente con nombre, email único, teléfono, dirección
- **pedidos**: creacion de un pedido de compra cliente, fecha, estado
- **nacionalidades**: crear las nacionalidades para los autores
- **pedidos_libros**: se crea una relación entre pedidos y libros con cantidades
- **transacciones**: pedido, método de pago,estado, total, fecha



## 🚀 Uso
1. Clona el repositorio:
   git clone <https://github.com/MarcelaSerrano98/bd-libreria.git>
