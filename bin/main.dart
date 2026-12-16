import 'package:community_hub_directory/models/listing.dart';
import 'package:community_hub_directory/services/directory_service.dart';

Future<void> main() async {
final service = DirectoryService();

await service.loadSampleListings();
service.printDirectoryReport();

print('--- Search: "clinic" ---');
_showResults(service.searchByName('clinic'));

print('--- Filter: Verified & Rating >= 4.6 ---');
_showResults(service.filterListings(onlyVerified: true, minRating: 4.6));

print('--- Sort: Monthly Fee (Low to High) ---');
_showResults(service.sortListings(sortBy: 'fee', descending: false));
}

void _showResults(List<Listing> listings) {
if (listings.isEmpty) {
print('No matching businesses found.\n');
return;
}
for (final listing in listings) {
print(listing.formatSummary());
}
}
