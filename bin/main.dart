import 'package:community_hub_directory/models/listing.dart';
import 'package:community_hub_directory/services/directory_service.dart';

Future<void> main() async {
  final service = DirectoryService();

  // 1. Simulate data loading
  await service.loadSampleListings();

  // 2. Generate report
  service.printDirectoryReport();

  // 3. Search by business name
  print('--- Search: "clinic" ---');
  _displayListings(service.searchByName('clinic'));

  // 4. Filter listings
  print('--- Filter: Verified & Rating >= 4.6 ---');
  _displayListings(service.filterListings(onlyVerified: true, minRating: 4.6));

  // 5. Sort listings (monthly fee low to high)
  print('--- Sort: Monthly Fee (Low to High) ---');
  _displayListings(service.sortListings(sortBy: 'fee', descending: false));
}

void _displayListings(List<Listing> listings) {
  if (listings.isEmpty) {
    print('No matching businesses found.\n');
    return;
  }
  for (final listing in listings) {
    print(listing.formatSummary());
  }
}
