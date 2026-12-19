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
import 'delivery_receipt.dart' as _ir0au47i;
import 'loan.dart' as _i7jednjp;
import 'match_line.dart' as _iape738h;

abstract class DeliveryTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DeliveryTask._({
    required this.ref,
    required this.allocation,
    required this.volunteer,
    required this.stage,
    this.receipt,
    this.loan,
  });

  factory DeliveryTask({
    required int ref,
    required _iape738h.MatchLine allocation,
    required int volunteer,
    required String stage,
    _ir0au47i.DeliveryReceipt? receipt,
    _i7jednjp.Loan? loan,
  }) = _DeliveryTaskImpl;

  factory DeliveryTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeliveryTask(
      ref: jsonSerialization['ref'] as int,
      allocation: _i2rqtwr5.Protocol().deserialize<_iape738h.MatchLine>(
        jsonSerialization['allocation'],
      ),
      volunteer: jsonSerialization['volunteer'] as int,
      stage: jsonSerialization['stage'] as String,
      receipt: jsonSerialization['receipt'] == null
          ? null
          : _i2rqtwr5.Protocol().deserialize<_ir0au47i.DeliveryReceipt>(
              jsonSerialization['receipt'],
            ),
      loan: jsonSerialization['loan'] == null
          ? null
          : _i2rqtwr5.Protocol().deserialize<_i7jednjp.Loan>(
              jsonSerialization['loan'],
            ),
    );
  }

  int ref;

  _iape738h.MatchLine allocation;

  int volunteer;

  String stage;

  _ir0au47i.DeliveryReceipt? receipt;

  _i7jednjp.Loan? loan;

  /// Returns a shallow copy of this [DeliveryTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DeliveryTask copyWith({
    int? ref,
    _iape738h.MatchLine? allocation,
    int? volunteer,
    String? stage,
    _ir0au47i.DeliveryReceipt? receipt = const _UndefinedDeliveryTask$receipt(),
    _i7jednjp.Loan? loan = const _UndefinedDeliveryTask$loan(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeliveryTask',
      'ref': ref,
      'allocation': allocation.toJson(),
      'volunteer': volunteer,
      'stage': stage,
      if (receipt != null) 'receipt': receipt?.toJson(),
      if (loan != null) 'loan': loan?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeliveryTask',
      'ref': ref,
      'allocation': allocation.toJsonForProtocol(),
      'volunteer': volunteer,
      'stage': stage,
      if (receipt != null) 'receipt': receipt?.toJsonForProtocol(),
      if (loan != null) 'loan': loan?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDeliveryTask$receipt extends _isc.UndefinedSentinel
    implements _ir0au47i.DeliveryReceipt {
  const _UndefinedDeliveryTask$receipt();
}

class _UndefinedDeliveryTask$loan extends _isc.UndefinedSentinel
    implements _i7jednjp.Loan {
  const _UndefinedDeliveryTask$loan();
}

class _DeliveryTaskImpl extends DeliveryTask {
  _DeliveryTaskImpl({
    required int ref,
    required _iape738h.MatchLine allocation,
    required int volunteer,
    required String stage,
    _ir0au47i.DeliveryReceipt? receipt,
    _i7jednjp.Loan? loan,
  }) : super._(
         ref: ref,
         allocation: allocation,
         volunteer: volunteer,
         stage: stage,
         receipt: receipt,
         loan: loan,
       );

  /// Returns a shallow copy of this [DeliveryTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DeliveryTask copyWith({
    int? ref,
    _iape738h.MatchLine? allocation,
    int? volunteer,
    String? stage,
    _ir0au47i.DeliveryReceipt? receipt = const _UndefinedDeliveryTask$receipt(),
    _i7jednjp.Loan? loan = const _UndefinedDeliveryTask$loan(),
  }) {
    return DeliveryTask(
      ref: ref ?? this.ref,
      allocation: allocation ?? this.allocation.copyWith(),
      volunteer: volunteer ?? this.volunteer,
      stage: stage ?? this.stage,
      receipt: receipt is _isc.UndefinedSentinel
          ? this.receipt?.copyWith()
          : receipt,
      loan: loan is _isc.UndefinedSentinel ? this.loan?.copyWith() : loan,
    );
  }
}
