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
import 'package:syncaid_client/src/protocol/protocol.dart' as _i2rqtwr5;
import 'resource_category.dart' as _ih4q0q5a;

abstract class RoomSettings
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomSettings._({
    required this.title,
    required this.purpose,
    required this.venue,
    required this.listed,
    required this.moderated,
    required this.zones,
    required this.categories,
    required this.limit,
    required this.priority,
    required this.hours,
  });

  factory RoomSettings({
    required String title,
    required String purpose,
    required String venue,
    required bool listed,
    required bool moderated,
    required List<String> zones,
    required List<_ih4q0q5a.ResourceCategory> categories,
    required int limit,
    required bool priority,
    required int hours,
  }) = _RoomSettingsImpl;

  factory RoomSettings.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomSettings(
      title: jsonSerialization['title'] as String,
      purpose: jsonSerialization['purpose'] as String,
      venue: jsonSerialization['venue'] as String,
      listed: _isc.BoolJsonExtension.fromJson(jsonSerialization['listed']),
      moderated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['moderated'],
      ),
      zones: _i2rqtwr5.Protocol().deserialize<List<String>>(
        jsonSerialization['zones'],
      ),
      categories: _i2rqtwr5.Protocol()
          .deserialize<List<_ih4q0q5a.ResourceCategory>>(
            jsonSerialization['categories'],
          ),
      limit: jsonSerialization['limit'] as int,
      priority: _isc.BoolJsonExtension.fromJson(jsonSerialization['priority']),
      hours: jsonSerialization['hours'] as int,
    );
  }

  String title;

  String purpose;

  String venue;

  bool listed;

  bool moderated;

  List<String> zones;

  List<_ih4q0q5a.ResourceCategory> categories;

  int limit;

  bool priority;

  int hours;

  /// Returns a shallow copy of this [RoomSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomSettings copyWith({
    String? title,
    String? purpose,
    String? venue,
    bool? listed,
    bool? moderated,
    List<String>? zones,
    List<_ih4q0q5a.ResourceCategory>? categories,
    int? limit,
    bool? priority,
    int? hours,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomSettings',
      'title': title,
      'purpose': purpose,
      'venue': venue,
      'listed': listed,
      'moderated': moderated,
      'zones': zones.toJson(),
      'categories': categories.toJson(valueToJson: (v) => v.toJson()),
      'limit': limit,
      'priority': priority,
      'hours': hours,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomSettings',
      'title': title,
      'purpose': purpose,
      'venue': venue,
      'listed': listed,
      'moderated': moderated,
      'zones': zones.toJson(),
      'categories': categories.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'limit': limit,
      'priority': priority,
      'hours': hours,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoomSettingsImpl extends RoomSettings {
  _RoomSettingsImpl({
    required String title,
    required String purpose,
    required String venue,
    required bool listed,
    required bool moderated,
    required List<String> zones,
    required List<_ih4q0q5a.ResourceCategory> categories,
    required int limit,
    required bool priority,
    required int hours,
  }) : super._(
         title: title,
         purpose: purpose,
         venue: venue,
         listed: listed,
         moderated: moderated,
         zones: zones,
         categories: categories,
         limit: limit,
         priority: priority,
         hours: hours,
       );

  /// Returns a shallow copy of this [RoomSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomSettings copyWith({
    String? title,
    String? purpose,
    String? venue,
    bool? listed,
    bool? moderated,
    List<String>? zones,
    List<_ih4q0q5a.ResourceCategory>? categories,
    int? limit,
    bool? priority,
    int? hours,
  }) {
    return RoomSettings(
      title: title ?? this.title,
      purpose: purpose ?? this.purpose,
      venue: venue ?? this.venue,
      listed: listed ?? this.listed,
      moderated: moderated ?? this.moderated,
      zones: zones ?? this.zones.map((e0) => e0).toList(),
      categories:
          categories ?? this.categories.map((e0) => e0.copyWith()).toList(),
      limit: limit ?? this.limit,
      priority: priority ?? this.priority,
      hours: hours ?? this.hours,
    );
  }
}
