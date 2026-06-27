import '../../domain/entities/car.dart';
import '../../domain/repositories/car_repository.dart';
import '../models/car_model.dart';

class CarRepositoryImpl implements CarRepository {
  @override
  List<Car> getCars() {
    final cars = <CarModel>[
      const CarModel(
        image:
            'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=700',
        name: 'Mercedes',
        year: '2023',
        description: 'Комфортная машина с красивым салоном и мягкой ездой.',
      ),
      const CarModel(
        image:
            'https://images.unsplash.com/photo-1621007947382-bb3c3994e3fb?w=700',
        name: 'Toyota Camry',
        year: '2020',
        description: 'Надежный автомобиль, который часто выбирают для семьи.',
      ),
      const CarModel(
        image:
            'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?w=700',
        name: 'Mustang',
        year: '2019',
        description: 'Спортивная машина, которая сразу привлекает внимание.',
      ),
      const CarModel(
        image:
            'https://images.unsplash.com/photo-1503736334956-4c8f8e92946d?w=700',
        name: 'Porsche',
        year: '2020',
        description: 'Быстрый автомобиль с узнаваемым дизайном.',
      ),
      const CarModel(
        image:
            'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=700',
        name: 'BMW',
        year: '2020',
        description: 'Стильная машина для тех, кто любит активную езду.',
      ),
      const CarModel(
        image:
            'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f4/2021_Kia_K5_GT-Line%2C_front_left.jpg/960px-2021_Kia_K5_GT-Line%2C_front_left.jpg',
        name: 'Kia',
        year: '2021',
        description: 'Практичный автомобиль с современным внешним видом.',
      ),
      const CarModel(
        image:
            'https://images.unsplash.com/photo-1560958089-b8a1929cea89?w=700',
        name: 'Tesla',
        year: '2022',
        description: 'Электромобиль с большим экраном и быстрым разгоном.',
      ),
    ];

    return cars;
  }
}
