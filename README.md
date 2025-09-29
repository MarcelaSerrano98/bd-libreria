# 📚 Base de Datos - Tienda de Libros

Se diseña una base de datos para una tienda de libros. La base de datos debe permitir el registro y gestión de libros, autores, clientes, pedidos y transacciones de compra. Se crea un diagrama UML E-R que represente la estructura de la base de datos y entregar una documentación detallada que explique las decisiones de diseño, las relaciones entre las tablas y las restricciones impuestas.
Permite manejar **libros, clientes, pedidos, autores y transacciones**.

## 📊 Contenido
- `esquema.png` → Diagrama UML E-R
- `libreria_lau.sql` → Script SQL con tablas y relaciones
- `documentacion.pdf` → Documento con explicación del diseño

## 🗂️ Tablas principales
- **libros**: título, ISBN único, precio, stock, editorial, categoría
- **categorias**: crear las categorias
- **editoriales**: crear las editoriales
- **autores**: nombre, fecha nacimiento, nacionalidad
- **autores_libros**: relacion entres autores y libros
- **clientes**: nombre, email único, teléfono, dirección
- **pedidos**: cliente, fecha, estado
- **pedidos**: cliente, fecha, estado
- **nacionalidades**: crear las nacionalidades
- **pedidos_libros**: relación entre pedidos y libros con cantidades
- **transacciones**: pedido, método de pago,estado, total, fecha



## 🚀 Uso
1. Clona el repositorio:
   git clone <https://github.com/MarcelaSerrano98/bd-libreria.git>
