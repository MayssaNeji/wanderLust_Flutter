import '../models/destination.dart';

class MockData {
  static final List<Destination> destinations = [
    Destination(
      id: '1',
      name: 'Eiffel Tower',
      location: 'Paris, France',
      description:
          'The Eiffel Tower is a wrought-iron lattice tower on the Champ de Mars in Paris, France.',
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/a/a8/Tour_Eiffel_Wikimedia_Commons.jpg',
      rating: 4.8,
      price: 250.0,
    ),
    Destination(
      id: '2',
      name: 'Santorini',
      location: 'Greece',
      description:
          'Santorini is one of the Cyclades islands in the Aegean Sea.',
      imageUrl:
          'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?q=80&w=1000',
      rating: 4.9,
      price: 1200.0,
    ),
    Destination(
      id: '3',
      name: 'Kyoto',
      location: 'Japan',
      description:
          'Kyoto is famous for its classical Buddhist temples, gardens, imperial palaces, Shinto shrines and traditional wooden houses.',
      imageUrl:
          'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1000',
      rating: 4.7,
      price: 1500.0,
    ),
    Destination(
      id: '4',
      name: 'Machu Picchu',
      location: 'Peru',
      description: 'Incan citadel set high in the Andes Mountains in Peru.',
      imageUrl:
          'https://images.unsplash.com/photo-1526392060635-9d6019884377?q=80&w=1000',
      rating: 4.9,
      price: 1100.0,
    ),
    Destination(
      id: '5',
      name: 'Bali',
      location: 'Indonesia',
      description:
          'Bali is an Indonesian island known for its forested volcanic mountains, iconic rice paddies, beaches and coral reefs.',
      imageUrl:
          'https://images.unsplash.com/photo-1544644181-1484b3fdfc62?q=80&w=1000',
      rating: 4.8,
      price: 800.0,
    ),
  ];
}
