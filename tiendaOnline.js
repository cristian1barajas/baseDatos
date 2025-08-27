// Seleccionar la base de datos
use tiendaOnline

// Insertar clientes
const clientes = db.clientes.insertMany([
  { nombre: "Laura Gómez", correo: "laura@gmail.com", direccion: "Calle 123", telefono: "3001234567" },
  { nombre: "Carlos Ruiz", correo: "carlosr@gmail.com", direccion: "Carrera 45", telefono: "3109876543" },
  { nombre: "Ana Torres", correo: "ana.torres@gmail.com", direccion: "Calle 12", telefono: "3114567890" },
  { nombre: "Javier Peña", correo: "javier@gmail.com", direccion: "Carrera 8", telefono: "3123456789" },
  { nombre: "Sofía Herrera", correo: "sofia.h@gmail.com", direccion: "Avenida 10", telefono: "3135678901" }
]);

// Insertar productos
const productos = db.productos.insertMany([
  { nombre: "Camisa Polo", precio: 45000, stock: 100, categoria: "ropa" },
  { nombre: "Zapatos Deportivos", precio: 85000, stock: 50, categoria: "calzado" },
  { nombre: "Pantalón Jeans", precio: 60000, stock: 75, categoria: "ropa" },
  { nombre: "Gorra", precio: 25000, stock: 120, categoria: "accesorios" },
  { nombre: "Chaqueta Impermeable", precio: 120000, stock: 30, categoria: "ropa" }
]);

// Obtener los ObjectId reales
const clienteIds = clientes.insertedIds;
const productoIds = productos.insertedIds;

// Insertar pedidos (usando los ObjectId anteriores)
db.pedidos.insertMany([
  {
    cliente_id: clienteIds["0"],
    fecha: new Date(),
    productos: [
      { producto_id: productoIds["0"], nombre: "Camisa Polo", cantidad: 2, precio_unitario: 45000 },
      { producto_id: productoIds["1"], nombre: "Zapatos Deportivos", cantidad: 1, precio_unitario: 85000 }
    ]
  },
  {
    cliente_id: clienteIds["1"],
    fecha: new Date(),
    productos: [
      { producto_id: productoIds["2"], nombre: "Pantalón Jeans", cantidad: 1, precio_unitario: 60000 },
      { producto_id: productoIds["3"], nombre: "Gorra", cantidad: 2, precio_unitario: 25000 }
    ]
  },
  {
    cliente_id: clienteIds["2"],
    fecha: new Date(),
    productos: [
      { producto_id: productoIds["4"], nombre: "Chaqueta Impermeable", cantidad: 1, precio_unitario: 120000 }
    ]
  },
  {
    cliente_id: clienteIds["3"],
    fecha: new Date(),
    productos: [
      { producto_id: productoIds["0"], nombre: "Camisa Polo", cantidad: 3, precio_unitario: 45000 }
    ]
  },
  {
    cliente_id: clienteIds["4"],
    fecha: new Date(),
    productos: [
      { producto_id: productoIds["1"], nombre: "Zapatos Deportivos", cantidad: 1, precio_unitario: 85000 },
      { producto_id: productoIds["3"], nombre: "Gorra", cantidad: 1, precio_unitario: 25000 }
    ]
  }
]);
