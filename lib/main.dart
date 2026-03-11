import 'package:flutter/material.dart';

void main() {
  runApp(const MiCarritoApp());
}

class MiCarritoApp extends StatelessWidget {
  const MiCarritoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: const PantallaCarrito(),
    );
  }
}

// 1. Clase Modelo actualizada con "cantidad"
class Producto {
  final String titulo;
  final String colorNombre;
  final Color colorCirculo;
  final String precio;
  final String imgUrl;
  bool seleccionado;
  int cantidad; // <--- Nueva propiedad funcional

  Producto({
    required this.titulo,
    required this.colorNombre,
    required this.colorCirculo,
    required this.precio,
    required this.imgUrl,
    this.seleccionado = false,
    this.cantidad = 1, // Por defecto empieza en 1
  });
}

class PantallaCarrito extends StatefulWidget {
  const PantallaCarrito({super.key});

  @override
  State<PantallaCarrito> createState() => _PantallaCarritoState();
}

class _PantallaCarritoState extends State<PantallaCarrito> {
  // 2. Lista de productos
  final List<Producto> productos = [
    Producto(
      titulo: "Base maquillaje Dior",
      colorNombre: "color avena",
      colorCirculo: const Color(0xFFF3CF98),
      precio: "\$ 1200 MXN",
      imgUrl: "https://raw.githubusercontent.com/KeylaPalacios/Act11_2dapantalla_divinebeauty/refs/heads/main/base.jpg",
    ),
    Producto(
      titulo: "Delineador de ojos CT.",
      colorNombre: "negro",
      colorCirculo: Colors.black,
      precio: "\$ 682 MXN",
      imgUrl: "https://raw.githubusercontent.com/KeylaPalacios/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/del.jpg",
    ),
    Producto(
      titulo: "Iluminador Fenty",
      colorNombre: "color brillante amarillo",
      colorCirculo: const Color(0xFFF9F9C5),
      precio: "\$ 850 MXN",
      imgUrl: "https://raw.githubusercontent.com/KeylaPalacios/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/ilu.jpg",
    ),
    Producto(
      titulo: "Labial Mate Velvet",
      colorNombre: "rojo carmín",
      colorCirculo: Colors.red,
      precio: "\$ 550 MXN",
      imgUrl: "https://raw.githubusercontent.com/KeylaPalacios/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/labb.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                child: Text(
                  "Carrito",
                  style: TextStyle(
                    color: Color(0xFFD81B60),
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Serif', 
                  ),
                ),
              ),
              
              const Divider(color: Colors.black, thickness: 1.5, height: 1),

              // 3. Generación de las 4 filas funcionales
              Column(
                children: productos.map((prod) {
                  return Container(
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.black12, width: 1)),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                    child: Row(
                      children: [
                        Checkbox(
                          value: prod.seleccionado,
                          shape: const CircleBorder(),
                          activeColor: const Color(0xFFD81B60),
                          onChanged: (val) {
                            setState(() => prod.seleccionado = val!);
                          },
                        ),
                        
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 1),
                          ),
                          child: Image.network(
                            prod.imgUrl,
                            width: 75,
                            height: 75,
                            fit: BoxFit.cover,
                          ),
                        ),
                        
                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(prod.titulo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  CircleAvatar(radius: 5, backgroundColor: prod.colorCirculo),
                                  const SizedBox(width: 6),
                                  Text(prod.colorNombre, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Text(prod.precio, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                            ],
                          ),
                        ),

                        // 4. RECUADRO FUNCIONAL DE SELECCIÓN DE CANTIDAD
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black45),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              value: prod.cantidad,
                              icon: const Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.black),
                              style: const TextStyle(color: Colors.black, fontSize: 16),
                              onChanged: (int? newValue) {
                                setState(() {
                                  prod.cantidad = newValue!;
                                });
                              },
                              // Generamos opciones del 1 al 10
                              items: List.generate(10, (index) => index + 1)
                                  .map<DropdownMenuItem<int>>((int value) {
                                return DropdownMenuItem<int>(
                                  value: value,
                                  child: Text(value.toString()),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}