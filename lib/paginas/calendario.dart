import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CalendarioView extends StatefulWidget {
  @override
  State<CalendarioView> createState() => _CalendarioViewState();
}

class _CalendarioViewState extends State<CalendarioView> {
  DateTime today = DateTime.now();
  Map<String, List<Map<String, String>>> actividadesPorDia = {};
  bool mostrarAgregarEvento = false;
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _subtituloController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _cargarActividadesUsuario();
  }

  Future<void> _cargarActividadesUsuario() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final snapshot = await FirebaseFirestore.instance
        .collection('usuarios')
        .doc(user.uid)
        .collection('actividades')
        .get();

    final Map<String, List<Map<String, String>>> actividades = {};
    for (var doc in snapshot.docs) {
      final data = doc.data();
      final Timestamp? fechaTs = data['fecha'];
      if (fechaTs != null) {
        // Only use the date part (set hour, min, sec, ms to zero)
        final DateTime fecha = fechaTs.toDate();
        final DateTime fechaSoloDia = DateTime(fecha.year, fecha.month, fecha.day);
        final String fechaKey = "${fechaSoloDia.year.toString().padLeft(4, '0')}-${fechaSoloDia.month.toString().padLeft(2, '0')}-${fechaSoloDia.day.toString().padLeft(2, '0')}";
        actividades.putIfAbsent(fechaKey, () => []);
        actividades[fechaKey]!.add({
          'title': data['titulo'] ?? '',
          'subtitle': data['subtitulo'] ?? '',
        });
      }
    }
    setState(() {
      actividadesPorDia = actividades;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String todayKey = "${today.year.toString().padLeft(4, '0')}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";
    final actividades = actividadesPorDia[todayKey] ?? [];
    final double calendarWidth = MediaQuery.of(context).size.width - 48; // 24 padding each side

    // Prepare a set of days with events for quick lookup
    final Set<DateTime> diasConEventos = actividadesPorDia.keys.map((k) {
      final partes = k.split('-');
      return DateTime(
        int.parse(partes[0]),
        int.parse(partes[1]),
        int.parse(partes[2]),
      );
    }).toSet();

    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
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
                  width: calendarWidth,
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
                    locale: 'es_ES',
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
                    calendarBuilders: CalendarBuilders(
                      defaultBuilder: (context, day, focusedDay) {
                        final isEventDay = diasConEventos.contains(DateTime(day.year, day.month, day.day));
                        if (isEventDay) {
                          return Container(
                            margin: const EdgeInsets.all(6.0),
                            decoration: BoxDecoration(
                              color: Color(0xFFD1B3FF), // Light purple
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${day.day}',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          );
                        }
                        return null;
                      },
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  width: calendarWidth,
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
                                  'Actividades',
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
                                  'Actividades',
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
              ),
              const SizedBox(height: 80), // For FAB space
            ],
          ),
        ),
        if (mostrarAgregarEvento)
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 8,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: SizedBox(
                      width: 320,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Añadir evento',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _tituloController,
                            decoration: const InputDecoration(
                              labelText: 'Título',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _subtituloController,
                            decoration: const InputDecoration(
                              labelText: 'Subtítulo',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    mostrarAgregarEvento = false;
                                    _tituloController.clear();
                                    _subtituloController.clear();
                                  });
                                },
                                child: const Text('Cancelar'),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: _guardarEvento,
                                child: const Text('Guardar'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        Positioned(
          bottom: 24,
          right: 24,
          child: FloatingActionButton(
            backgroundColor: Color(0xFFD1B3FF), // Light purple
            onPressed: () {
              setState(() {
                mostrarAgregarEvento = true;
              });
            },
            child: const Icon(Icons.add),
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

  Future<void> _guardarEvento() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final String titulo = _tituloController.text.trim();
    final String subtitulo = _subtituloController.text.trim();
    if (titulo.isEmpty) return;
    // Only save the date part (no time)
    final DateTime fechaSoloDia = DateTime(today.year, today.month, today.day);
    await FirebaseFirestore.instance
        .collection('usuarios')
        .doc(user.uid)
        .collection('actividades')
        .add({
      'titulo': titulo,
      'subtitulo': subtitulo,
      'fecha': Timestamp.fromDate(fechaSoloDia),
    });
    _tituloController.clear();
    _subtituloController.clear();
    setState(() {
      mostrarAgregarEvento = false;
    });
    await _cargarActividadesUsuario();
  }
}
