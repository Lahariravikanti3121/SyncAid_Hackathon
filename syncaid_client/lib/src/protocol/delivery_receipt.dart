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

abstract class DeliveryReceipt
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DeliveryReceipt._({
    required this.reference,
    required this.at,
    required this.recipient,
  });

  factory DeliveryReceipt({
    required String reference,
    required DateTime at,
    required int recipient,
  }) = _DeliveryReceiptImpl;

  factory DeliveryReceipt.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeliveryReceipt(
      reference: jsonSerialization['reference'] as String,
      at: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      recipient: jsonSerialization['recipient'] as int,
    );
  }

  String reference;

  DateTime at;

  int recipient;

  /// Returns a shallow copy of this [DeliveryReceipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DeliveryReceipt copyWith({
    String? reference,
    DateTime? at,
    int? recipient,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeliveryReceipt',
      'reference': reference,
      'at': at.toJson(),
      'recipient': recipient,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeliveryReceipt',
      'reference': reference,
      'at': at.toJson(),
      'recipient': recipient,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DeliveryReceiptImpl extends DeliveryReceipt {
  _DeliveryReceiptImpl({
    required String reference,
    required DateTime at,
    required int recipient,
  }) : super._(
         reference: reference,
         at: at,
         recipient: recipient,
       );

  /// Returns a shallow copy of this [DeliveryReceipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DeliveryReceipt copyWith({
    String? reference,
    DateTime? at,
    int? recipient,
  }) {
    return DeliveryReceipt(
      reference: reference ?? this.reference,
      at: at ?? this.at,
      recipient: recipient ?? this.recipient,
    );
  }
}
