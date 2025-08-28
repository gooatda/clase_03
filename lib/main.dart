import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

void main() {
  runApp(const IronManApp());
}

class IronManApp extends StatefulWidget {
  const IronManApp({super.key});

  @override
  State<IronManApp> createState() => _IronManAppState();
}

class _IronManAppState extends State<IronManApp> {
  int _selectedIndex = 0;
  final String _username = "Tony Stark"; // Nombre ficticio

  // Páginas del BottomNavigationBar
  late final List<Widget> _pages = [
    HomeScreen(username: _username),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Iron Man App"),
          centerTitle: true,
          backgroundColor: Colors.red.shade700,
          actions: const [
            Icon(Icons.notifications),
            SizedBox(width: 12),
            Icon(Icons.settings),
            SizedBox(width: 12),
          ],
        ),

        // Drawer lateral
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                accountName: Text(_username),
                accountEmail: const Text("ironman@starkindustries.com"),
                currentAccountPicture: const CircleAvatar(
                  backgroundImage: AssetImage("clase_3/assets/ironman.jpg"),//-- imagem  Iron Man---//
                ),
                decoration: BoxDecoration(color: Colors.red.shade700),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text("Inicio"),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Volviendo a Inicio")),
                  );
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text("Acerca de Stark Industries"),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Tecnología al servicio del mundo")),
                  );
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),

      
        body: _pages[_selectedIndex],

        
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Inicio",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Perfil",
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.red.shade700,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}
