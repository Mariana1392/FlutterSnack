import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Card + Snackbar Demo',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _showSnackBar(BuildContext context) {
    final snack = SnackBar(
      backgroundColor: Colors.teal[600],
      content: Row(
        children: const [
          Icon(Icons.check_circle_outline, color: Colors.white),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              '¡Gracias por interactuar con nosotros!',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      duration: const Duration(seconds: 3),
      action: SnackBarAction(
        label: 'Cerrar',
        textColor: Colors.white,
        onPressed: () {},
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snack);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 217, 147, 183),
        title: const Text('Tarjeta Interactiva'),
        centerTitle: true,
        elevation: 3,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SizedBox(
            width: 360,
            child: Card(
              elevation: 10,
              color: Colors.white,
              shadowColor: Colors.tealAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.hardEdge,
              child: InkWell(
                onTap: () => _showSnackBar(context),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Imagen de portada (desde un link)
Image.network(
  'https://cdn.pixabay.com/photo/2015/11/17/13/13/bulldog-1047518_1280.jpg', 
  height: 200,
  fit: BoxFit.cover,
  errorBuilder: (context, error, stackTrace) => const Icon(
    Icons.broken_image,
    size: 100,
    color: Colors.grey,
  ),
),



                    // Contenido textual
                    Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Ternura y Aventura',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 234, 176, 232),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Explora nuevos mundos, conociendo perritos lindos y dejate llevar por su ternura y impulsa tus ganas de adoptar un perrito panzon y descubre lo que puedes lograr con un solo toque.',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black87,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                    // Pie de la card
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18.0, vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Row(
                            children: [
                              Icon(Icons.favorite_border,
                                  color: Color.fromARGB(255, 232, 163, 204), size: 20),
                              SizedBox(width: 6),
                              Text('128 likes',
                                  style: TextStyle(fontSize: 13)),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.access_time,
                                  color: Colors.grey, size: 18),
                              SizedBox(width: 4),
                              Text('Actualizado hoy',
                                  style: TextStyle(fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: const Icon(Icons.message),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Mensaje desde el botón flotante.'),
            ),
          );
        },
      ),
    );
  }
}
