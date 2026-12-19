
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class PlaceEndpoint extends Endpoint {
  /// Returns all places stored in the database.
  Future<List<Place>> getPlaces(Session session) async {
    return await Place.db.find(session);
  }

  /// Adds the initial Hyderabad locations without duplicates.
  Future<void> seedPlaces(Session session) async {
    final existingPlaces = await Place.db.find(session);

    final existingNames = existingPlaces
        .map((place) => place.name.toLowerCase())
        .toSet();

    final places = [
      Place(
        name: 'Charminar',
        description: 'Discover the history of Hyderabad’s iconic monument.',
        category: 'Historic monument',
        latitude: 17.3616,
        longitude: 78.4747,
        unlockRadius: 100,
      ),
      Place(
        name: 'Golconda Fort',
        description: 'Explore the stories of this magnificent hilltop fortress.',
        category: 'Heritage site',
        latitude: 17.3833,
        longitude: 78.4011,
        unlockRadius: 100,
      ),
      Place(
        name: 'Chowmahalla Palace',
        description: 'Discover the royal heritage of Hyderabad.',
        category: 'Royal heritage',
        latitude: 17.3578,
        longitude: 78.4717,
        unlockRadius: 100,
      ),
      Place(
        name: 'Qutb Shahi Tombs',
        description: 'Explore the history of the Qutb Shahi dynasty.',
        category: 'Historic monument',
        latitude: 17.3947,
        longitude: 78.3950,
        unlockRadius: 100,
      ),
      Place(
        name: 'Salar Jung Museum',
        description: 'Discover remarkable art and historical collections.',
        category: 'Museum',
        latitude: 17.3713,
        longitude: 78.4804,
        unlockRadius: 100,
      ),
    ];

    for (final place in places) {
      if (!existingNames.contains(place.name.toLowerCase())) {
        await Place.db.insertRow(session, place);
      }
    }
  }
}
