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

abstract class Story
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Story._({
    this.id,
    required this.placeId,
    required this.title,
    required this.content,
    this.imageUrl,
    this.audioUrl,
    required this.source,
    required this.isApproved,
  });

  factory Story({
    int? id,
    required int placeId,
    required String title,
    required String content,
    String? imageUrl,
    String? audioUrl,
    required String source,
    required bool isApproved,
  }) = _StoryImpl;

  factory Story.fromJson(Map<String, dynamic> jsonSerialization) {
    return Story(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      title: jsonSerialization['title'] as String,
      content: jsonSerialization['content'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      audioUrl: jsonSerialization['audioUrl'] as String?,
      source: jsonSerialization['source'] as String,
      isApproved: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isApproved'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int placeId;

  String title;

  String content;

  String? imageUrl;

  String? audioUrl;

  String source;

  bool isApproved;

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Story copyWith({
    int? id,
    int? placeId,
    String? title,
    String? content,
    String? imageUrl,
    String? audioUrl,
    String? source,
    bool? isApproved,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      'placeId': placeId,
      'title': title,
      'content': content,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (audioUrl != null) 'audioUrl': audioUrl,
      'source': source,
      'isApproved': isApproved,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      'placeId': placeId,
      'title': title,
      'content': content,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (audioUrl != null) 'audioUrl': audioUrl,
      'source': source,
      'isApproved': isApproved,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoryImpl extends Story {
  _StoryImpl({
    int? id,
    required int placeId,
    required String title,
    required String content,
    String? imageUrl,
    String? audioUrl,
    required String source,
    required bool isApproved,
  }) : super._(
         id: id,
         placeId: placeId,
         title: title,
         content: content,
         imageUrl: imageUrl,
         audioUrl: audioUrl,
         source: source,
         isApproved: isApproved,
       );

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Story copyWith({
    Object? id = _Undefined,
    int? placeId,
    String? title,
    String? content,
    Object? imageUrl = _Undefined,
    Object? audioUrl = _Undefined,
    String? source,
    bool? isApproved,
  }) {
    return Story(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      title: title ?? this.title,
      content: content ?? this.content,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      audioUrl: audioUrl is String? ? audioUrl : this.audioUrl,
      source: source ?? this.source,
      isApproved: isApproved ?? this.isApproved,
    );
  }
}
