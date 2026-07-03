import 'package:flutter/material.dart';

class CircuitDetailScreen extends StatefulWidget {
  final String title;
  final String imagePath;

  const CircuitDetailScreen({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  State<CircuitDetailScreen> createState() => _CircuitDetailScreenState();
}

class _CircuitDetailScreenState extends State<CircuitDetailScreen> {
  final List<Map<String, String>> _attractions = [];

  @override
  void initState() {
    super.initState();
    _addDefaultAttraction();
  }

  void _addDefaultAttraction() {
    if (widget.title == 'Northern Circuit') {
      _attractions.add({'title': 'Tarangire', 'subtitle': 'Home of Elephants'});
    } else if (widget.title == 'Zanzibar') {
      _attractions.add({'title': 'Stone Town', 'subtitle': 'The historical heart'});
    } else if (widget.title == 'Southern Circuit') {
      _attractions.add({'title': 'Selous Game Reserve', 'subtitle': 'Largest in Africa'});
    } else if (widget.title == 'Western Tanzania') {
      _attractions.add({'title': 'Gombe Stream', 'subtitle': 'Chimpanzee tracking'});
    }
  }

  void _showAddAttractionBottomSheet() {
    final TextEditingController siteController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFFBE790), // Yellowish color from image
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: siteController,
                decoration: const InputDecoration(
                  hintText: 'Tour site',
                  border: InputBorder.none,
                ),
                style: const TextStyle(fontSize: 18),
              ),
              const Divider(color: Colors.black26),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  hintText: 'Description',
                  border: InputBorder.none,
                ),
                style: const TextStyle(fontSize: 18),
              ),
              const Divider(color: Colors.black26),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (siteController.text.isNotEmpty &&
                      descriptionController.text.isNotEmpty) {
                    setState(() {
                      _attractions.add({
                        'title': siteController.text,
                        'subtitle': descriptionController.text,
                      });
                    });
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF3E5F5), // Light purple
                  foregroundColor: const Color(0xFF4F5B93), // Darker purple text
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                ),
                child: const Text('Add location', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green.shade500,
        elevation: 0,
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w500),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.black87),
            onPressed: _showAddAttractionBottomSheet,
          ),
        ],
        centerTitle: true,
      ),
      body: Column(
        children: [
          // The map image section
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                widget.imagePath,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
              ),
            ),
          ),

          // List of attractions
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: _attractions.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: _buildAttractionCard(
                      _attractions[index]['title']!,
                      _attractions[index]['subtitle']!,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddAttractionBottomSheet,
        backgroundColor: const Color(0xFFEADDFF),
        child: const Icon(Icons.add, color: Colors.black),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildAttractionCard(String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade500,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF4F5B93), // Purplish color
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFFFBE790), // Light yellow color
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
