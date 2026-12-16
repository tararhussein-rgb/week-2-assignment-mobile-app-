class Listing {
  final String id;
  final String name;
  final String category;
  final String neighborhood;
  final double rating;
  final double monthlyFee;
  final bool isVerified;

  // Optional fields using Dart null safety
  final String? website;
  final String? phoneNumber;
  final String? description;

  const Listing({
    required this.id,
    required this.name,
    required this.category,
    required this.neighborhood,
    required this.rating,
    required this.monthlyFee,
    required this.isVerified,
    this.website,
    this.phoneNumber,
    this.description,
  });

  String formatSummary() {
    final badge = isVerified ? '[Verified]' : '[Unverified]';
    final phone = phoneNumber ?? 'Phone not listed';
    final site = website ?? 'No website';
    final notes = description ?? 'No description provided.';

    return '''
----------------------------------------
$name $badge
ID: $id | Category: $category | Area: $neighborhood
Rating: ${rating.toStringAsFixed(1)} / 5.0 | Monthly Fee: KES ${monthlyFee.toStringAsFixed(0)}
Phone: $phone | Website: $site
About: $notes
''';
  }
}
