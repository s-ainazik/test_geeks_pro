import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/routes/app_routes.dart';
import '../../domain/entities/car.dart';

class CarCard extends StatelessWidget {
  final Car car;

  const CarCard({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: CachedNetworkImage(
            imageUrl: car.image,
            width: 86,
            height: 62,
            fit: BoxFit.cover,
            placeholder: (context, url) {
              return Container(
                width: 86,
                height: 62,
                color: const Color(0xFFE7EAF3),
                child: const Icon(Icons.directions_car, color: Colors.grey),
              );
            },
            errorWidget: (context, url, error) {
              return Container(
                width: 86,
                height: 62,
                color: const Color(0xFFE7EAF3),
                child: const Icon(Icons.image_not_supported),
              );
            },
          ),
        ),
        title: Text(
          car.name,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            car.year,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.pushNamed(context, AppRoutes.detail, arguments: car);
        },
      ),
    );
  }
}
