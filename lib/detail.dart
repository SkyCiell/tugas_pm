import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final List<Map<String, String>> details = List.generate(6, (index) {
    return {
      "title": "Project ${index + 1}",
      "desc": "This is a short description of project ${index + 1}."
    };
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 16 / 3,
              child: Image.network(
                "https://images.pexels.com/photos/8440346/pexels-photo-8440346.jpeg",
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 20),

          const Text(
            "All Projects",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Column(
            children: List.generate(details.length, (index) {
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  leading: const Icon(Icons.work_outline),
                  title: Text(details[index]["title"]!),
                  subtitle: Text(details[index]["desc"]!),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    // Bisa diarahkan ke halaman detail per project
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Clicked ${details[index]["title"]!}"),
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
