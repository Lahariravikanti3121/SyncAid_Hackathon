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

abstract class SupplyLot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SupplyLot._({
    required this.ref,
    required this.owner,
    required this.item,
    required this.zone,
    required this.note,
    required this.total,
    required this.free,
  });

  factory SupplyLot({
    required int ref,
    required int owner,
    required int item,
    required String zone,
    required String note,
    required int total,
    required int free,
  }) = _SupplyLotImpl;

  factory SupplyLot.fromJson(Map<String, dynamic> jsonSerialization) {
    return SupplyLot(
      ref: jsonSerialization['ref'] as int,
      owner: jsonSerialization['owner'] as int,
      item: jsonSerialization['item'] as int,
      zone: jsonSerialization['zone'] as String,
      note: jsonSerialization['note'] as String,
      total: jsonSerialization['total'] as int,
      free: jsonSerialization['free'] as int,
    );
  }

  int ref;

  int owner;

  int item;

  String zone;

  String note;

  int total;

  int free;

  /// Returns a shallow copy of this [SupplyLot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SupplyLot copyWith({
    int? ref,
    int? owner,
    int? item,
    String? zone,
    String? note,
    int? total,
    int? free,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SupplyLot',
      'ref': ref,
      'owner': owner,
      'item': item,
      'zone': zone,
      'note': note,
      'total': total,
      'free': free,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SupplyLot',
      'ref': ref,
      'owner': owner,
      'item': item,
      'zone': zone,
      'note': note,
      'total': total,
      'free': free,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SupplyLotImpl extends SupplyLot {
  _SupplyLotImpl({
    required int ref,
    required int owner,
    required int item,
    required String zone,
    required String note,
    required int total,
    required int free,
  }) : super._(
         ref: ref,
         owner: owner,
         item: item,
         zone: zone,
         note: note,
         total: total,
         free: free,
       );

  /// Returns a shallow copy of this [SupplyLot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SupplyLot copyWith({
    int? ref,
    int? owner,
    int? item,
    String? zone,
    String? note,
    int? total,
    int? free,
  }) {
    return SupplyLot(
      ref: ref ?? this.ref,
      owner: owner ?? this.owner,
      item: item ?? this.item,
      zone: zone ?? this.zone,
      note: note ?? this.note,
      total: total ?? this.total,
      free: free ?? this.free,
    );
  }
}
