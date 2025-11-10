import 'package:flutter/material.dart';
import 'pages/inicio_page.dart';
import 'pages/categoria_page.dart';
import 'pages/carrito_page.dart';
import 'pages/perfil_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Índice actual del tab seleccionado en el BottomNavigationBar.
  int _currentIndex = 0;

  // Lista de títulos para el AppBar según el tab actual.
  final List<String> _titles = const [
    'Inicio',
    'Categoria',
    'Carrito',
    'Perfil',
  ];

  // Páginas (de momento vacías) asociadas a cada tab.
  // Nota: Usamos widgets separados para que luego puedas llenarlos.
  final List<Widget> _pages = const [
    InicioPage(),
    CategoriaPage(),
    CarritoPage(),
    PerfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    // Scaffold principal que contiene AppBar, body y BottomNavigationBar.
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Título cambia según el tab seleccionado.
        title: Text(_titles[_currentIndex]),
      ),
      // IndexedStack mantiene el estado de cada página cuando cambias de tab.
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      // Paginador inferior (BottomNavigationBar) que permite cambiar de página.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          // Al tocar un ítem, actualizamos el índice y forzamos un rebuild.
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categoria',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Carrito',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
