import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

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
    _CalendarioView(),
    Center(child: Text('Tutor IA', style: TextStyle(fontSize: 28, color: Colors.black))),
    Center(child: Text('Comunidad', style: TextStyle(fontSize: 28, color: Colors.black))),
    Center(child: Text('Perfil', style: TextStyle(fontSize: 28, color: Colors.black))),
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
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        showUnselectedLabels: true,
        showSelectedLabels: true,
        currentIndex: _selectedIndex,
        onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home_filled,
              size: 24,
              color: _selectedIndex == 0 ? navBarIconColors[0] : Colors.grey[600],
            ),
            label: 'Oportunidades',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.calendar_month_outlined,
              size: 24,
              color: _selectedIndex == 1 ? navBarIconColors[1] : Colors.grey[600],
            ),
            label: 'Calendario',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.school_outlined,
              size: 24,
              color: _selectedIndex == 2 ? navBarIconColors[2] : Colors.grey[600],
            ),
            label: 'Tutor IA',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.groups_outlined,
              size: 24,
              color: _selectedIndex == 3 ? navBarIconColors[3] : Colors.grey[600],
            ),
            label: 'Comunidad',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person_2_outlined,
              size: 24,
              color: _selectedIndex == 4 ? navBarIconColors[4] : Colors.grey[600],
            ),
            label: 'Perfil',
          ),
        ],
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

class _CalendarioView extends StatefulWidget {
  @override
  State<_CalendarioView> createState() => _CalendarioViewState();
}

class _CalendarioViewState extends State<_CalendarioView> {
  DateTime today = DateTime.now();

  // Example activities for scholarships by date
  final Map<String, List<Map<String, String>>> actividadesPorDia = {
    // Format: 'yyyy-MM-dd'
    '2025-08-25': [
      {
        'title': 'Entrega de documentos Beca Excelencia',
        'subtitle': '10:00 AM - Edificio A, Oficina de Becas',
      },
      {
        'title': 'Charla informativa Beca Deportiva',
        'subtitle': '12:00 PM - Gimnasio Universitario',
      },
    ],
    '2025-08-26': [
      {
        'title': 'Entrevista Beca Talento STEM',
        'subtitle': '09:00 AM - Laboratorio 3',
      },
    ],
    // Add more dates and activities as needed
  };

  @override
  Widget build(BuildContext context) {
    // Get activities for the selected day
    final String todayKey = "${today.year.toString().padLeft(4, '0')}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";
    final actividades = actividadesPorDia[todayKey] ?? [];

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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.blueGrey[50],
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16.0),
            child: TableCalendar(
              locale: 'en_US',
              focusedDay: today,
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
              ),
              availableGestures: AvailableGestures.all,
              selectedDayPredicate: (day) => isSameDay(day, today),
              firstDay: DateTime.utc(2010, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              onDaySelected: _onDaySelected,
            ),
          ),
        ),
        // Card with rounded corners for activities
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: actividades.isNotEmpty
              ? Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  color: Colors.blueGrey[50],
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Actividades de becas',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...actividades.map((actividad) => Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    actividad['title'] ?? '',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    actividad['subtitle'] ?? '',
                                    style: const TextStyle(
                                      color: Colors.black54,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                )
              : Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  color: Colors.blueGrey[50],
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Actividades de becas',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'No hay actividades para este día.',
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  void _onDaySelected(DateTime day, DateTime focusedDay) {
    setState(() {
      today = day;
    });
  }
}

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
                    backgroundColor: const Color(0xFFFFFFFF),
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