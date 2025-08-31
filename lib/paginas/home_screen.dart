
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'calendario.dart';
import 'tutor_ia.dart';
import 'comunidad.dart';
import 'perfil.dart';


class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Define a list of colors for each nav bar icon when selected
  final List<Color> navBarIconColors = [
    Color(0xFFFD7400), // Oportunidades
    Color(0xFF3B82F6), // Calendario
    Color(0xFF10B981), // Tutor IA
    Color(0xFF6366F1), // Comunidad
    Color(0xFF6B7280), // Perfil
  ];
  int _selectedIndex = 0;

  // Firestore instance
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> fetchPosts() async {
    final snapshot = await _db.collection('posts').get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  List<Widget> get _views => [
    _OportunidadesView(fetchPosts: fetchPosts),
    CalendarioView(),
    TutorIAChatView(),
    ComunidadView(),
    PerfilView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/fondo.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: _views[_selectedIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_filled),
            selectedIcon: Icon(Icons.home_filled, color: navBarIconColors[0]),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_outlined, color: navBarIconColors[1]),
            label: 'Calendario',
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school_outlined, color: navBarIconColors[2]),
            label: 'Tutor IA',
          ),
          NavigationDestination(
            icon: const Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups_outlined, color: navBarIconColors[3]),
            label: 'Comunidad',
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_2_outlined),
            selectedIcon: Icon(Icons.person_2_outlined, color: navBarIconColors[4]),
            label: 'Perfil',
          ),
        ],
        height: 70,
        backgroundColor: Colors.white.withOpacity(0.95),
        indicatorColor: Colors.black12,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
    );
  }
}


class _OportunidadesView extends StatelessWidget {
  final Future<List<Map<String, dynamic>>> Function() fetchPosts;
  const _OportunidadesView({required this.fetchPosts});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 40.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                color: Colors.transparent,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/images/logocompleto 1.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Firestore posts list
        Expanded(
          child: FutureBuilder<List<Map<String, dynamic>>>(
            future: fetchPosts(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error al cargar oportunidades'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text('No hay oportunidades disponibles'));
              }
              final cardData = snapshot.data!;
              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                itemCount: cardData.length,
                itemBuilder: (context, index) {
                  final data = cardData[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 24.0),
                    child: _CustomCard(
                      header: data['usuario'] ?? '',
                      title: data['title'] ?? '',
                      description: data['description'] ?? '',
                      imageUrl: data['imagen'],
                      userImageUrl: data['userimage'],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

// ...existing code...


class _CustomCard extends StatelessWidget {
  final String header;
  final String title;
  final String description;
  final String? imageUrl;
  final String? userImageUrl;

  const _CustomCard({
    required this.header,
    required this.title,
    required this.description,
    this.imageUrl,
    this.userImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      elevation: 6,
      child: Container(
        width: double.infinity,
        // Removed minHeight constraint to allow card to shrink/grow with content
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipOval(
                  child: userImageUrl != null && userImageUrl!.isNotEmpty
                      ? Image.network(
                          userImageUrl!,
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/logosimple.png',
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Image.asset(
                          'assets/images/logosimple.png',
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),
                ),
                const SizedBox(width: 12),
                Text(
                  header,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Spacer(),
                Icon(Icons.more_vert, color: Colors.grey[600]),
              ],
            ),
            const SizedBox(height: 28),
            Center(
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(
                  maxHeight: 320, // Less tall than before
                ),
                child: AspectRatio(
                  aspectRatio: 4/5, // Less tall than a square (portrait style)
                  child: imageUrl != null && imageUrl!.isNotEmpty
                      ? Image.network(
                          imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/example.png',
                            fit: BoxFit.cover,
                          ),
                        )
                      : Image.asset(
                          'assets/images/example.png',
                          fit: BoxFit.cover,
                        ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
            const SizedBox(height: 12),
            Text(description, style: TextStyle(color: Colors.grey[700], fontSize: 15)),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFD7400),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  child: const Text('Aplicar', style: TextStyle(color: Colors.black)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ...existing code...
