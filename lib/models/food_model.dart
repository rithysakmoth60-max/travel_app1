class Food {
  final String name;
  final String location;
  final String price;
  final String rating;
  final String imageUrl;
  final String description;

  Food({
    required this.name,
    required this.location,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.description,
  });
}

// --- UPDATED LIST WITH LOCAL ASSETS ---
List<Food> dummyFoods = [
  Food(
    name: "Ah-mork",
    location: "Siem Reap, Cambodia",
    price: "5",
    rating: "4.5",
    imageUrl: "lib/assets/food2.jpeg", // Using local asset
    description:
        "Amok is a traditional Cambodian curry steamed in banana leaves with fish or chicken.",
  ),
  Food(
    name: "Kuy Teav",
    location: "Phnom Penh, Cambodia",
    price: "4",
    rating: "4.7",
    imageUrl: "lib/assets/food8.jpeg", // Using local asset
    description:
        "Kuy Teav is a Cambodian noodle soup consisting of rice noodles with pork stock.",
  ),
  Food(
    name: "Bok-Terk-Krerng",
    location: "Battambang",
    price: "5",
    rating: "4.8",
    imageUrl: "lib/assets/food5.jpeg",
    description:
        "A famous Cambodian dipping sauce served with fresh vegetables and fish.",
  ),
  Food(
    name: "Nom Banh Chok",
    location: "Kampot",
    price: "3",
    rating: "4.6",
    imageUrl: "lib/assets/food7.jpeg",
    description:
        "Khmer noodles topped with a fish-based green curry gravy made from lemongrass.",
  ),
  Food(
    name: "Bok l'hong",
    location: "Phnom Penh",
    price: "2.5",
    rating: "4.9",
    imageUrl: "lib/assets/food4.jpeg",
    description: "a very popular dish in Cambodia.",
  ),
];
