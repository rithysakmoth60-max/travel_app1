class Place {
  final String title;
  final String location;
  final double rating;
  final String imageUrl;
  // --- ADDED FIELDS FOR DETAIL FLOW ---
  final int price;
  final String description;
  final int reviews;

  Place({
    required this.title,
    required this.location,
    required this.rating,
    required this.imageUrl,
    this.price = 37, // Default price
    this.description =
        "Discover the ancient wonders of this historic site, featuring stunning architecture and rich cultural heritage.",
    this.reviews = 100,
  });
}

// --- UPDATED DATA LIST ---
List<Place> dummyPlaces = [
  Place(
    title: "Angkor Wat",
    location: "Siem Reap, Cambodia",
    rating: 5.0,
    imageUrl: "lib/assets/travel8.jpeg",
    price: 37,
    reviews: 5400,
    description:
        "Angkor Wat is a temple complex in Cambodia and is the largest religious monument in the world, on a site measuring 162.6 hectares.",
  ),
  Place(
    title: "Bayon Temple",
    location: "Siem Reap, Cambodia",
    rating: 4.8,
    imageUrl: "lib/assets/travel5.jpeg",
    price: 37,
    reviews: 3200,
    description:
        "The Bayon is a well-known and richly decorated Khmer temple at Angkor in Cambodia.",
  ),
  Place(
    title: "Ta Prohm",
    location: "Siem Reap, Cambodia",
    rating: 4.7,
    imageUrl: "lib/assets/travel3.jpeg",
    price: 37,
    reviews: 2800,
    description:
        "Ta Prohm is the modern name of the temple at Angkor, Siem Reap Province, Cambodia, built in the Bayon style largely in the late 12th and early 13th centuries.",
  ),
  Place(
    title: "Pub Street",
    location: "Siem Reap, Cambodia",
    rating: 4.5,
    imageUrl: "lib/assets/travel20.jpeg",
    price: 0, // Free entry
    reviews: 1500,
    description:
        "Pub Street is the center of nightlife in Siem Reap, lined with bars, restaurants, and bright neon lights.",
  ),
  Place(
    title: "Floating Village",
    location: "Siem Reap, Cambodia",
    rating: 4.6,
    imageUrl: "lib/assets/travel21.jpeg",
    price: 25,
    reviews: 900,
    description:
        "Kampong Phluk is a cluster of three villages of stilted houses built within the floodplain of the Tonle Sap about 16 km southeast of Siem Reap.",
  ),
  Place(
    title: "Kulen Mountain",
    location: "Siem Reap, Cambodia",
    rating: 4.8,
    imageUrl: "lib/assets/travel22.jpeg",
    price: 20,
    reviews: 600,
    description:
        "Phnom Kulen is a mountain range and a part of Phnom Kulen National Park in Siem Reap Province.",
  ),
];
