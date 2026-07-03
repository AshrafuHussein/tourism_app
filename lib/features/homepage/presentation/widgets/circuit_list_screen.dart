import 'package:flutter/material.dart';
import 'package:tourism_app/features/homepage/presentation/screens/circuit_detail_screen.dart';

class CircuitListScreen extends StatelessWidget {
  const CircuitListScreen({super.key});

  // list of circuits available in tanzania
  final List<Map<String, String>> circuits = const [
    {
      'title': 'Northern Circuit',
      'image': 'assets/images/northen-circuit.jpg',
    },
    {'title': 'Zanzibar', 'image': 'assets/images/coastal-circuit.jpg'},
    {
      'title': 'Southern Circuit',
      'image': 'assets/images/southern-circuit.jpg',
    },
    {'title': 'Western Tanzania', 'image': 'assets/images/western-circuit.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: circuits.length,
      itemBuilder: (context, index) {
        final item = circuits[index];

        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CircuitDetailScreen(
                  title: item['title']!,
                  imagePath: item['image']!,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(8),
          child: Container(
            height: 120,
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
            clipBehavior: Clip.antiAlias,

            decoration: BoxDecoration(
              color: Colors.green[600],
              borderRadius: BorderRadius.circular(0),
              border: Border.all(color: Colors.white, width: 1),
            ),
            child: Row(
              children: [
                // left side of the square [IMAGE]
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(item['image']!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // right side [GREEN TEXT BLOCK]
                Expanded(child: Center(
                  child: Text(item['title']!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFBE790),
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                  ),
                  ),
                ))
              ],
            ),
          ),
        );
      },
    );
  }
}
