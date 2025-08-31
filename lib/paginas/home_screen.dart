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
    _TutorIAChatView(),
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

// --- Tutor IA Chat Section (must be at top-level, after all other classes) ---

class _TutorIAChatView extends StatefulWidget {
  @override
  State<_TutorIAChatView> createState() => _TutorIAChatViewState();
}

class _TutorIAChatViewState extends State<_TutorIAChatView> {
  final List<_ChatMessage> _messages = [
    _ChatMessage(text: '¡Hola! Soy tu Tutor IA. ¿En qué puedo ayudarte hoy?', isUser: false),
  ];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true));
      _controller.clear();
      // Simulate a response (replace with real AI logic)
      Future.delayed(Duration(milliseconds: 600), () {
        setState(() {
          _messages.add(_ChatMessage(text: 'Recibido: "$text". Pronto te responderé.', isUser: false));
          _scrollToBottom();
        });
      });
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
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
        const SizedBox(height: 12),
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.85),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: ListView.builder(
              controller: _scrollController,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                if (msg.isUser) {
                  // User message bubble
                  return Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Material(
                        color: Color(0xFFFD7400),
                        borderRadius: BorderRadius.circular(18),
                        elevation: 2,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
                          child: Text(
                            msg.text,
                            style: const TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  );
                } else {
                  // Bot message bubble with icon
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.blueGrey[100],
                            child: Icon(Icons.smart_toy, color: Color(0xFF6366F1)),
                          ),
                          const SizedBox(width: 8),
                          Material(
                            color: Colors.blueGrey[100],
                            borderRadius: BorderRadius.circular(18),
                            elevation: 2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
                              child: Text(
                                msg.text,
                                style: const TextStyle(color: Colors.black87, fontSize: 15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: 'Escribe tu mensaje...',
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: Icon(Icons.send, color: Color(0xFFFD7400)),
                onPressed: _sendMessage,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;
  _ChatMessage({required this.text, required this.isUser});
}

// --- Comunidad (Community Forums) Section ---
class ComunidadView extends StatelessWidget {
  final List<Map<String, String>> forumPosts = const [
    {
      'user': 'Sofía Martínez',
      'avatar': 'assets/images/profile.png',
      'title': '¿Cómo aplicar a la Beca Excelencia?',
      'subtitle': '¿Alguien sabe si la carta de recomendación es obligatoria?',
    },
    {
      'user': 'Luis Gómez',
      'avatar': 'assets/images/profile.png',
      'title': 'Fechas importantes para becas',
      'subtitle': '¿Cuándo publican los resultados de la Beca Deportiva?',
    },
    {
      'user': 'Valeria Ruiz',
      'avatar': 'assets/images/profile.png',
      'title': 'Movilidad internacional',
      'subtitle': '¿Qué universidades están disponibles para intercambio este año?',
    },
    {
      'user': 'Carlos Ramírez',
      'avatar': 'assets/images/profile.png',
      'title': 'Requisitos Beca Talento STEM',
      'subtitle': '¿Piden promedio mínimo para postularse?',
    },
    {
      'user': 'Lucía Fernández',
      'avatar': 'assets/images/profile.png',
      'title': 'Documentos para apoyo socioeconómico',
      'subtitle': '¿Dónde se entregan los papeles para la beca?',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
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
          padding: const EdgeInsets.only(top: 16.0, left: 16, right: 16, bottom: 8),
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.deepPurple.shade100, width: 1.2),
            ),
            child: Row(
              children: [
                const SizedBox(width: 8),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Buscar en foros...',
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                Icon(Icons.search, color: Colors.deepPurple, size: 26),
                const SizedBox(width: 8),
              ],
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: forumPosts.length,
            itemBuilder: (context, index) {
              final post = forumPosts[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                color: Colors.white.withOpacity(0.92),
                elevation: 2,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(post['avatar']!),
                    backgroundColor: Colors.deepPurple.shade50,
                  ),
                  title: Text(
                    post['title']!,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  subtitle: Text(
                    post['subtitle']!,
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey[600]),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  dense: false,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// --- Perfil (Profile) Section ---

class PerfilView extends StatelessWidget {
  final String profilePic = 'assets/images/profile.png';
  final Map<String, String> personalData = const {
    'Nombre': 'María López',
    'Email': 'maria.lopez@email.com',
    'Número': '+52 123 456 7890',
    'Carrera': 'Ingeniería en Sistemas',
    'Edad': '21',
    'Escuela': 'Universidad Nacional',
  };
  final List<Map<String, String>> activeApplications = const [
    {
      'beca': 'Beca Excelencia Académica',
      'estado': 'En revisión',
      'fecha': '25/08/2025',
    },
    {
      'beca': 'Beca Talento STEM',
      'estado': 'Documentos enviados',
      'fecha': '20/08/2025',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 36.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile picture card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              elevation: 6,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 28.0, horizontal: 24.0),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 48,
                      backgroundImage: AssetImage(profilePic),
                      backgroundColor: Colors.deepPurple.shade50,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      personalData['Nombre'] ?? '',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Personal data card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              elevation: 4,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Datos personales',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    buildPersonalDataRow(Icons.email, 'Email', personalData['Email'] ?? ''),
                    const SizedBox(height: 10),
                    buildPersonalDataRow(Icons.phone, 'Número', personalData['Número'] ?? ''),
                    const SizedBox(height: 10),
                    buildPersonalDataRow(Icons.school, 'Carrera', personalData['Carrera'] ?? ''),
                    const SizedBox(height: 10),
                    buildPersonalDataRow(Icons.cake, 'Edad', personalData['Edad'] ?? ''),
                    const SizedBox(height: 10),
                    buildPersonalDataRow(Icons.location_city, 'Escuela', personalData['Escuela'] ?? ''),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Active applications card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              elevation: 4,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Aplicaciones activas',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    ...activeApplications.map((app) => Padding(
                          padding: const EdgeInsets.only(bottom: 14.0),
                          child: Row(
                            children: [
                              Icon(Icons.assignment_turned_in, color: Color(0xFFFD7400)),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(app['beca'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                    Text('Estado: ${app['estado']}', style: const TextStyle(color: Colors.black54, fontSize: 14)),
                                    Text('Fecha: ${app['fecha']}', style: const TextStyle(color: Colors.black54, fontSize: 13)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )),
                    if (activeApplications.isEmpty)
                      const Text('No tienes aplicaciones activas.', style: TextStyle(color: Colors.black54, fontSize: 15)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

Widget buildPersonalDataRow(IconData icon, String label, String value) {
  return Row(
    children: [
      Icon(icon, color: Color(0xFF6366F1)),
      const SizedBox(width: 12),
      Text('$label:', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
      const SizedBox(width: 8),
      Expanded(
        child: Text(value, style: const TextStyle(fontSize: 15, color: Colors.black87)),
      ),
    ],
  );
}