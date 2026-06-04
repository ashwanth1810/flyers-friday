class FlyerModel {
  final String id;
  final String title;
  final String storeName;
  final String storeLogoUrl;
  final String imageUrl;
  final String category;
  final double distance;
  final double price;
  final String description;
  final String location;
  final String validFrom;
  final String validTo;
  final String offerType;
  final int viewCount;
  bool isSaved;

  FlyerModel({
    required this.id,
    required this.title,
    required this.storeName,
    required this.storeLogoUrl,
    required this.imageUrl,
    required this.category,
    required this.distance,
    required this.price,
    required this.description,
    required this.location,
    required this.validFrom,
    required this.validTo,
    required this.offerType,
    required this.viewCount,
    this.isSaved = false,
  });
}
