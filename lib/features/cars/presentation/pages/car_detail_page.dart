import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/car.dart';

class CarDetailPage extends StatelessWidget {
  final Car car;

  const CarDetailPage({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(car.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: car.image,
                height: 230,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) {
                  return Container(
                    height: 230,
                    color: const Color(0xFFE7EAF3),
                    child: const Icon(Icons.directions_car, size: 54),
                  );
                },
                errorWidget: (context, url, error) {
                  return Container(
                    height: 230,
                    color: const Color(0xFFE7EAF3),
                    child: const Icon(Icons.image_not_supported, size: 54),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            Text(
              car.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'Год выпуска: ${car.year}',
              style: const TextStyle(
                fontSize: 17,
                color: Color(0xFF5363C6),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Описание',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              car.description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.4,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
