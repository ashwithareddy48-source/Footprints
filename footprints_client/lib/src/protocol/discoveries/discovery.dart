/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Discovery
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Discovery._({
    this.id,
    required this.userId,
    required this.placeId,
    required this.unlockedAt,
  });

  factory Discovery({
    int? id,
    required String userId,
    required int placeId,
    required DateTime unlockedAt,
  }) = _DiscoveryImpl;

  factory Discovery.fromJson(Map<String, dynamic> jsonSerialization) {
    return Discovery(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      placeId: jsonSerialization['placeId'] as int,
      unlockedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['unlockedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userId;

  int placeId;

  DateTime unlockedAt;

  /// Returns a shallow copy of this [Discovery]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Discovery copyWith({
    int? id,
    String? userId,
    int? placeId,
    DateTime? unlockedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Discovery',
      if (id != null) 'id': id,
      'userId': userId,
      'placeId': placeId,
      'unlockedAt': unlockedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Discovery',
      if (id != null) 'id': id,
      'userId': userId,
      'placeId': placeId,
      'unlockedAt': unlockedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DiscoveryImpl extends Discovery {
  _DiscoveryImpl({
    int? id,
    required String userId,
    required int placeId,
    required DateTime unlockedAt,
  }) : super._(
         id: id,
         userId: userId,
         placeId: placeId,
         unlockedAt: unlockedAt,
       );

  /// Returns a shallow copy of this [Discovery]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Discovery copyWith({
    Object? id = _Undefined,
    String? userId,
    int? placeId,
    DateTime? unlockedAt,
  }) {
    return Discovery(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      placeId: placeId ?? this.placeId,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }
}
