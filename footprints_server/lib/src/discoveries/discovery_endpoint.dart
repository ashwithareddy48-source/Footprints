
import 'dart:math';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class DiscoveryEndpoint extends Endpoint {
  Future<List<Discovery>> getDiscoveries(
    Session session,
    String userId,
  ) async {
    return await Discovery.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
  }

  Future<bool> unlockPlace(
    Session session,
    String userId,
    int placeId,
    double userLatitude,
    double userLongitude,
  ) async {
    final place = await Place.db.findById(session, placeId);

    if (place == null) return false;

    final distance = _distanceInMeters(
      userLatitude,
      userLongitude,
      place.latitude,
      place.longitude,
    );

    if (distance > place.unlockRadius) return false;

    final existing = await Discovery.db.findFirstRow(
      session,
      where: (t) =>
          t.userId.equals(userId) & t.placeId.equals(placeId),
    );

    if (existing != null) return true;

    await Discovery.db.insertRow(
      session,
      Discovery(
        userId: userId,
        placeId: placeId,
        unlockedAt: DateTime.now(),
      ),
    );

    return true;
  }

  double _distanceInMeters(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadius = 6371000.0;
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);

    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(lat1)) *
            cos(_toRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    return earthRadius * 2 * atan2(sqrt(a), sqrt(1 - a));
  }

  double _toRadians(double degrees) => degrees * pi / 180;
}
