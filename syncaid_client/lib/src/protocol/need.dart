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

abstract class Need
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Need._({
    required this.ref,
    required this.owner,
    required this.item,
    required this.zone,
    required this.note,
    required this.quantity,
    required this.urgency,
    required this.rank,
    required this.cancelled,
  });

  factory Need({
    required int ref,
    required int owner,
    required int item,
    required String zone,
    required String note,
    required int quantity,
    required int urgency,
    required int rank,
    required bool cancelled,
  }) = _NeedImpl;

  factory Need.fromJson(Map<String, dynamic> jsonSerialization) {
    return Need(
      ref: jsonSerialization['ref'] as int,
      owner: jsonSerialization['owner'] as int,
      item: jsonSerialization['item'] as int,
      zone: jsonSerialization['zone'] as String,
      note: jsonSerialization['note'] as String,
      quantity: jsonSerialization['quantity'] as int,
      urgency: jsonSerialization['urgency'] as int,
      rank: jsonSerialization['rank'] as int,
      cancelled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['cancelled'],
      ),
    );
  }

  int ref;

  int owner;

  int item;

  String zone;

  String note;

  int quantity;

  int urgency;

  int rank;

  bool cancelled;

  /// Returns a shallow copy of this [Need]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Need copyWith({
    int? ref,
    int? owner,
    int? item,
    String? zone,
    String? note,
    int? quantity,
    int? urgency,
    int? rank,
    bool? cancelled,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Need',
      'ref': ref,
      'owner': owner,
      'item': item,
      'zone': zone,
      'note': note,
      'quantity': quantity,
      'urgency': urgency,
      'rank': rank,
      'cancelled': cancelled,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Need',
      'ref': ref,
      'owner': owner,
      'item': item,
      'zone': zone,
      'note': note,
      'quantity': quantity,
      'urgency': urgency,
      'rank': rank,
      'cancelled': cancelled,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _NeedImpl extends Need {
  _NeedImpl({
    required int ref,
    required int owner,
    required int item,
    required String zone,
    required String note,
    required int quantity,
    required int urgency,
    required int rank,
    required bool cancelled,
  }) : super._(
         ref: ref,
         owner: owner,
         item: item,
         zone: zone,
         note: note,
         quantity: quantity,
         urgency: urgency,
         rank: rank,
         cancelled: cancelled,
       );

  /// Returns a shallow copy of this [Need]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Need copyWith({
    int? ref,
    int? owner,
    int? item,
    String? zone,
    String? note,
    int? quantity,
    int? urgency,
    int? rank,
    bool? cancelled,
  }) {
    return Need(
      ref: ref ?? this.ref,
      owner: owner ?? this.owner,
      item: item ?? this.item,
      zone: zone ?? this.zone,
      note: note ?? this.note,
      quantity: quantity ?? this.quantity,
      urgency: urgency ?? this.urgency,
      rank: rank ?? this.rank,
      cancelled: cancelled ?? this.cancelled,
    );
  }
}
