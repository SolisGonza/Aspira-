import 'package:flutter/material.dart';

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

  // Example data for scholarships
  final List<Map<String, String>> cardData = [
    {
      'header': 'María López',
      'title': 'Beca Excelencia Académica',
      'description': 'Otorgada a estudiantes con promedio mayor a 9.0. Cubre el 80% de la colegiatura durante toda la carrera.',
    },
    {
      'header': 'Juan Pérez',
      'title': 'Beca Deportiva',
      'description': 'Para atletas destacados en deportes representativos. Incluye apoyo económico y acceso a instalaciones deportivas.',
    },
    {
      'header': 'Ana Torres',
      'title': 'Beca de Movilidad Internacional',
      'description': 'Apoyo para realizar un semestre en el extranjero. Incluye gastos de viaje y manutención.',
    },
    {
      'header': 'Carlos Ramírez',
      'title': 'Beca Talento STEM',
      'description': 'Dirigida a estudiantes de carreras científicas y tecnológicas. Cubre el 70% de la colegiatura.',
    },
    {
      'header': 'Lucía Fernández',
      'title': 'Beca Apoyo Socioeconómico',
      'description': 'Para estudiantes con necesidad económica comprobada. Cubre hasta el 90% de la colegiatura.',
    },
  ];

  List<Widget> get _views => [
  _OportunidadesView(cardData: cardData),
  CalendarioView(),
  TutorIAChatView(),
  ComunidadView(),
  PerfilView(),
  ];

// ...existing code...
// ...existing code...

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
  final List<Map<String, String>> cardData;
  const _OportunidadesView({required this.cardData});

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
        // Scrollable list of cards
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            itemCount: cardData.length,
            itemBuilder: (context, index) {
              final data = cardData[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: _CustomCard(
                  header: data['header']!,
                  title: data['title']!,
                  description: data['description']!,
                ),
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

  const _CustomCard({
    required this.header,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      elevation: 6,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 320),
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipOval(
                  child: Image.asset(
                    'assets/images/profile.png',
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
              child: SizedBox(
                height: 100,
                child: Image.asset(
                  'assets/images/example.png',
                  fit: BoxFit.contain,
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
