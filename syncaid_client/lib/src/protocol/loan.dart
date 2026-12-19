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

abstract class Loan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Loan._({
    required this.due,
    required this.stage,
  });

  factory Loan({
    required DateTime due,
    required String stage,
  }) = _LoanImpl;

  factory Loan.fromJson(Map<String, dynamic> jsonSerialization) {
    return Loan(
      due: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['due']),
      stage: jsonSerialization['stage'] as String,
    );
  }

  DateTime due;

  String stage;

  /// Returns a shallow copy of this [Loan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Loan copyWith({
    DateTime? due,
    String? stage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Loan',
      'due': due.toJson(),
      'stage': stage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Loan',
      'due': due.toJson(),
      'stage': stage,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LoanImpl extends Loan {
  _LoanImpl({
    required DateTime due,
    required String stage,
  }) : super._(
         due: due,
         stage: stage,
       );

  /// Returns a shallow copy of this [Loan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Loan copyWith({
    DateTime? due,
    String? stage,
  }) {
    return Loan(
      due: due ?? this.due,
      stage: stage ?? this.stage,
    );
  }
}
