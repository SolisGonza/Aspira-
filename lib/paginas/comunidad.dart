import 'package:flutter/material.dart';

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
