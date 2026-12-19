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

abstract class Operation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Operation._({
    required this.kind,
    required this.nonce,
    required this.target,
    required this.amount,
    required this.item,
    required this.zone,
    required this.note,
  });

  factory Operation({
    required String kind,
    required String nonce,
    required int target,
    required int amount,
    required int item,
    required String zone,
    required String note,
  }) = _OperationImpl;

  factory Operation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Operation(
      kind: jsonSerialization['kind'] as String,
      nonce: jsonSerialization['nonce'] as String,
      target: jsonSerialization['target'] as int,
      amount: jsonSerialization['amount'] as int,
      item: jsonSerialization['item'] as int,
      zone: jsonSerialization['zone'] as String,
      note: jsonSerialization['note'] as String,
    );
  }

  String kind;

  String nonce;

  int target;

  int amount;

  int item;

  String zone;

  String note;

  /// Returns a shallow copy of this [Operation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Operation copyWith({
    String? kind,
    String? nonce,
    int? target,
    int? amount,
    int? item,
    String? zone,
    String? note,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Operation',
      'kind': kind,
      'nonce': nonce,
      'target': target,
      'amount': amount,
      'item': item,
      'zone': zone,
      'note': note,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Operation',
      'kind': kind,
      'nonce': nonce,
      'target': target,
      'amount': amount,
      'item': item,
      'zone': zone,
      'note': note,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OperationImpl extends Operation {
  _OperationImpl({
    required String kind,
    required String nonce,
    required int target,
    required int amount,
    required int item,
    required String zone,
    required String note,
  }) : super._(
         kind: kind,
         nonce: nonce,
         target: target,
         amount: amount,
         item: item,
         zone: zone,
         note: note,
       );

  /// Returns a shallow copy of this [Operation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Operation copyWith({
    String? kind,
    String? nonce,
    int? target,
    int? amount,
    int? item,
    String? zone,
    String? note,
  }) {
    return Operation(
      kind: kind ?? this.kind,
      nonce: nonce ?? this.nonce,
      target: target ?? this.target,
      amount: amount ?? this.amount,
      item: item ?? this.item,
      zone: zone ?? this.zone,
      note: note ?? this.note,
    );
  }
}
