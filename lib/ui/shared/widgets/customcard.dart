import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.title,
    required this.descreption,
    required this.image,
    required this.count,
    required this.isAvilable,
  });

  final String title; // ← غير قابل للـ null
  final String descreption; // ← غير قابل للـ null
  final String image; // ← غير قابل للـ null
  final String count; // ← غير قابل للـ null
  final bool isAvilable; // ← غير قابل للـ null

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shadowColor: Colors.blueGrey,
      child: Column(
        children: [
          Text(image, style: TextStyle(fontSize: 18, color: Colors.green)),
          Text(
            title,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
          ),
          Text(
            descreption,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w200),
          ),
          Text('الكمية: $count', style: const TextStyle(fontSize: 18)),
          Text(
            isAvilable ? 'متوفر' : 'غير متوفر',
            style: TextStyle(
              fontSize: 18,
              color: isAvilable ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
