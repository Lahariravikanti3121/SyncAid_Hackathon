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

abstract class MatchLine
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchLine._({
    required this.lot,
    required this.need,
    required this.quantity,
    required this.reason,
  });

  factory MatchLine({
    required int lot,
    required int need,
    required int quantity,
    required String reason,
  }) = _MatchLineImpl;

  factory MatchLine.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchLine(
      lot: jsonSerialization['lot'] as int,
      need: jsonSerialization['need'] as int,
      quantity: jsonSerialization['quantity'] as int,
      reason: jsonSerialization['reason'] as String,
    );
  }

  int lot;

  int need;

  int quantity;

  String reason;

  /// Returns a shallow copy of this [MatchLine]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchLine copyWith({
    int? lot,
    int? need,
    int? quantity,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchLine',
      'lot': lot,
      'need': need,
      'quantity': quantity,
      'reason': reason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchLine',
      'lot': lot,
      'need': need,
      'quantity': quantity,
      'reason': reason,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MatchLineImpl extends MatchLine {
  _MatchLineImpl({
    required int lot,
    required int need,
    required int quantity,
    required String reason,
  }) : super._(
         lot: lot,
         need: need,
         quantity: quantity,
         reason: reason,
       );

  /// Returns a shallow copy of this [MatchLine]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchLine copyWith({
    int? lot,
    int? need,
    int? quantity,
    String? reason,
  }) {
    return MatchLine(
      lot: lot ?? this.lot,
      need: need ?? this.need,
      quantity: quantity ?? this.quantity,
      reason: reason ?? this.reason,
    );
  }
}
