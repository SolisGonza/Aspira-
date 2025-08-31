import 'package:flutter/material.dart';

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
