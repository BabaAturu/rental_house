class HouseModel {
  final String id;
  final String ownerId;
  final String title;
  final String description;
  final String address;
  final double price;
  final List<String> imageUrls;
  final int bedrooms;
  final int bathrooms;
  final bool isAvailable;
  final String category;
  final List<String> amenities;
  final int views; 
  final int bookingCount; 
  final double? latitude;
  final double? longitude;

  HouseModel({
    required this.id,
    required this.ownerId,
    required this.title,
    required this.description,
    required this.address,
    required this.price,
    required this.imageUrls,
    required this.bedrooms,
    required this.bathrooms,
    this.isAvailable = true,
    required this.category,
    this.amenities = const [],
    this.views = 0,
    this.bookingCount = 0,
    this.latitude,
    this.longitude,
  });

  HouseModel copyWith({
    String? id,
    String? ownerId,
    String? title,
    String? description,
    String? address,
    double? price,
    List<String>? imageUrls,
    int? bedrooms,
    int? bathrooms,
    bool? isAvailable,
    String? category,
    List<String>? amenities,
    int? views,
    int? bookingCount,
    double? latitude,
    double? longitude,
  }) {
    return HouseModel(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      description: description ?? this.description,
      address: address ?? this.address,
      price: price ?? this.price,
      imageUrls: imageUrls ?? this.imageUrls,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      isAvailable: isAvailable ?? this.isAvailable,
      category: category ?? this.category,
      amenities: amenities ?? this.amenities,
      views: views ?? this.views,
      bookingCount: bookingCount ?? this.bookingCount,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ownerId': ownerId,
      'title': title,
      'description': description,
      'address': address,
      'price': price,
      'imageUrls': imageUrls,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'isAvailable': isAvailable,
      'category': category,
      'amenities': amenities,
      'views': views,
      'bookingCount': bookingCount,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory HouseModel.fromMap(Map<String, dynamic> map, String id) {
    return HouseModel(
      id: id,
      ownerId: map['ownerId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      address: map['address'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      bedrooms: map['bedrooms'] ?? 0,
      bathrooms: map['bathrooms'] ?? 0,
      isAvailable: map['isAvailable'] ?? true,
      category: map['category'] ?? 'Apartment',
      amenities: List<String>.from(map['amenities'] ?? []),
      views: map['views'] ?? 0,
      bookingCount: map['bookingCount'] ?? 0,
      latitude: map['latitude']?.toDouble(),
      longitude: map['longitude']?.toDouble(),
    );
  }
}
