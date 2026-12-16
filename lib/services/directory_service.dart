import '../models/listing.dart';

class DirectoryService {
  final List<Listing> _listings = [];

  List<Listing> get allListings => List.unmodifiable(_listings);

  /// Simulates loading business listings asynchronously from an external source.
  Future<void> loadSampleListings() async {
    print('Loading community business directory...');
    await Future.delayed(const Duration(seconds: 2));

    _listings
      ..clear()
      ..addAll([
        const Listing(
          id: 'BUS-001',
          name: 'Savanna Roast & Bakery',
          category: 'Food & Cafe',
          neighborhood: 'Kilimani',
          rating: 4.8,
          monthlyFee: 4500,
          isVerified: true,
          website: 'https://savannaroast.example.com',
          phoneNumber: '+254 712 345 001',
          description: 'Artisanal coffee, sourdough bread, and study tables.',
        ),
        const Listing(
          id: 'BUS-002',
          name: 'Rift Valley Cycle & Repair',
          category: 'Auto & Mobility',
          neighborhood: 'Westlands',
          rating: 4.5,
          monthlyFee: 3000,
          isVerified: true,
          phoneNumber: '+254 722 345 002',
          description: 'Bicycle tune-ups, spare parts, and e-bike checks.',
        ),
        const Listing(
          id: 'BUS-003',
          name: 'Amani Family Clinic',
          category: 'Health & Wellness',
          neighborhood: 'South B',
          rating: 4.9,
          monthlyFee: 6000,
          isVerified: true,
          website: 'https://amaniclinic.example.com',
          phoneNumber: '+254 733 345 003',
        ),
        const Listing(
          id: 'BUS-004',
          name: 'Ufundi Makerspace',
          category: 'Education & Tech',
          neighborhood: 'CBD',
          rating: 4.3,
          monthlyFee: 5000,
          isVerified: false,
          description: 'Coding workshops, 3D printing, and coworking.',
        ),
        const Listing(
          id: 'BUS-005',
          name: 'Greenleaf Organic Grocer',
          category: 'Food & Cafe',
          neighborhood: 'Karen',
          rating: 4.6,
          monthlyFee: 4000,
          isVerified: true,
          phoneNumber: '+254 701 345 005',
          description: 'Fresh farm produce, honey, and eco refills.',
        ),
      ]);

    print('Loaded ${_listings.length} listings.\n');
  }

  /// Generates summary stats and category counts using loops and a Map.
  void printDirectoryReport() {
    if (_listings.isEmpty) {
      print('No listings available.');
      return;
    }

    final Map<String, int> categoryCounts = {};
    double ratingSum = 0;
    double totalMonthlyFees = 0;
    int verifiedCount = 0;

    for (final listing in _listings) {
      categoryCounts[listing.category] =
          (categoryCounts[listing.category] ?? 0) + 1;
      ratingSum += listing.rating;
      totalMonthlyFees += listing.monthlyFee;
      if (listing.isVerified) {
        verifiedCount++;
      }
    }

    final double avgRating = ratingSum / _listings.length;

    print('=== COMMUNITY HUB DIRECTORY REPORT ===');
    print('Total Listings: ${_listings.length}');
    print('Verified Listings: $verifiedCount / ${_listings.length}');
    print('Average Rating: ${avgRating.toStringAsFixed(2)} / 5.0');
    print('Total Monthly Fees: KES ${totalMonthlyFees.toStringAsFixed(0)}');
    print('Listings by Category:');
    categoryCounts.forEach((category, count) {
      print('  - $category: $count');
    });
    print('====================================\n');
  }

  /// Filters listings by category, neighborhood, minimum rating, and verification status.
  List<Listing> filterListings({
    String? category,
    String? neighborhood,
    double? minRating,
    bool? onlyVerified,
  }) {
    return _listings.where((listing) {
      final matchesCategory = category == null ||
          listing.category.toLowerCase() == category.toLowerCase();
      final matchesArea = neighborhood == null ||
          listing.neighborhood.toLowerCase() == neighborhood.toLowerCase();
      final matchesRating = minRating == null || listing.rating >= minRating;
      final matchesVerified =
          onlyVerified == null || listing.isVerified == onlyVerified;

      return matchesCategory && matchesArea && matchesRating && matchesVerified;
    }).toList();
  }

  /// Searches listings by business name (case-insensitive substring match).
  List<Listing> searchByName(String query) {
    final cleaned = query.trim().toLowerCase();
    if (cleaned.isEmpty) return [];

    return _listings
        .where((listing) => listing.name.toLowerCase().contains(cleaned))
        .toList();
  }

  /// Returns a sorted copy of listings without mutating the original list.
  List<Listing> sortListings({
    String sortBy = 'rating',
    bool descending = true,
  }) {
    final sortedCopy = List<Listing>.from(_listings);

    sortedCopy.sort((a, b) {
      int comparison;
      switch (sortBy.toLowerCase()) {
        case 'name':
          comparison = a.name.toLowerCase().compareTo(b.name.toLowerCase());
          break;
        case 'fee':
          comparison = a.monthlyFee.compareTo(b.monthlyFee);
          break;
        case 'rating':
        default:
          comparison = a.rating.compareTo(b.rating);
          break;
      }
      return descending ? -comparison : comparison;
    });

    return sortedCopy;
  }
}
