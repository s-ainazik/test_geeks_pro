import 'package:flutter/material.dart';

import '../../features/cars/domain/entities/car.dart';
import '../../features/cars/presentation/pages/car_detail_page.dart';
import '../../features/cars/presentation/pages/car_list_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String detail = '/detail';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    if (settings.name == detail) {
      final car = settings.arguments as Car;

      return MaterialPageRoute(builder: (_) => CarDetailPage(car: car));
    }

    return MaterialPageRoute(builder: (_) => const CarListPage());
  }
}
