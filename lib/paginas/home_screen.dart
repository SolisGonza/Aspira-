
import 'package:flutter/material.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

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
    return FutureBuilder(
      future: Firebase.initializeApp(),
      builder: (context, firebaseSnapshot) {
        if (firebaseSnapshot.connectionState != ConnectionState.done) {
          return Center(child: CircularProgressIndicator());
        }
        if (firebaseSnapshot.hasError) {
          return Center(child: Text('Error inicializando Firebase'));
        }
        // Firebase is ready, now build the UI and fetch Firestore data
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
      },
    );
  }
}

// ...existing code...



class _CustomCard extends StatefulWidget {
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
  State<_CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<_CustomCard> {
  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      elevation: 6,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipOval(
                  child: widget.userImageUrl != null && widget.userImageUrl!.isNotEmpty
                      ? Image.network(
                          widget.userImageUrl!,
                          width: 36,
                          height: 36,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/logosimple.png',
                            width: 36,
                            height: 36,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Image.asset(
                          'assets/images/logosimple.png',
                          width: 36,
                          height: 36,
                          fit: BoxFit.cover,
                        ),
                ),
                const SizedBox(width: 8),
                Text(
                  widget.header,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Spacer(),
                Icon(Icons.more_vert, color: Colors.grey[600]),
              ],
            ),
            const SizedBox(height: 14),
            Center(
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(
                  maxHeight: 220,
                ),
                child: AspectRatio(
                  aspectRatio: 4/5,
                  child: widget.imageUrl != null && widget.imageUrl!.isNotEmpty
                      ? Image.network(
                          widget.imageUrl!,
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
            const SizedBox(height: 14),
            Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 8),
            Text(widget.description, style: TextStyle(color: Colors.grey[700], fontSize: 14)),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Favorite button on the left
                IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : Colors.grey[600],
                  ),
                  tooltip: isFav ? 'Quitar de favoritos' : 'Agregar a favoritos',
                  onPressed: () {
                    setState(() {
                      isFav = !isFav;
                    });
                  },
                ),
                // Aplicar button on the right
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFD7400),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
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
