class Hotel {
  final String imageUrl;
  final String title;
  final String location;
  final double rating; // <--- MUST BE double (Number)
  final int reviews;
  final int price;
  var description; // <--- MUST BE int (Number)

  Hotel({
    required this.imageUrl,
    required this.title,
    required this.location,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.description,
  });
}

// --- UPDATED DATA LIST ---
final List<Hotel> dummyHotels = [
  Hotel(
    imageUrl: 'lib/assets/hotel1.jpeg',
    title: 'Tanei Angkor Resort',
    location: 'Siem Reap',
    rating: 4.8, // Number
    reviews: 120,
    price: 45,
    description: '', // Number
  ),
  Hotel(
    imageUrl: 'lib/assets/hotel2.jpeg',
    title: 'Royal Crown Hotel',
    location: 'Siem Reap',
    rating: 4.5,
    reviews: 80,
    price: 35,
    description: '',
  ),
  Hotel(
    imageUrl: 'lib/assets/hotel3.jpeg',
    title: 'Prana Hotel',
    location: 'Siem Reap',
    rating: 3.9,
    reviews: 50,
    price: 25,
    description: '',
  ),
  Hotel(
    imageUrl: 'lib/assets/hotel4.jpeg',
    title: 'Sokha Angkor Resort',
    location: 'Siem Reap',
    rating: 4.9,
    reviews: 300,
    price: 120,
    description: '', // Luxury
  ),
  Hotel(
    imageUrl: 'lib/assets/hotel5.jpeg',
    title: 'Lub d Cambodia',
    location: 'Siem Reap',
    rating: 4.6,
    reviews: 200,
    price: 15,
    description: '', // Budget
  ),
];
