import 'package:flutter/material.dart';

import '../../data/repositories/car_repository_impl.dart';
import '../../domain/usecases/get_cars.dart';
import '../widgets/car_card.dart';

class CarListPage extends StatelessWidget {
  const CarListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final getCars = GetCars(CarRepositoryImpl());
    final cars = getCars();

    return Scaffold(
      appBar: AppBar(title: const Text('Cars')),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
        itemCount: cars.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: Text(
                'Список автомобилей',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
              ),
            );
          }

          return CarCard(car: cars[index - 1]);
        },
      ),
    );
  }
}
