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

abstract class Dispute
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Dispute._({
    required this.ref,
    required this.task,
    required this.reporter,
    required this.reason,
    required this.resolution,
  });

  factory Dispute({
    required int ref,
    required int task,
    required int reporter,
    required String reason,
    required String resolution,
  }) = _DisputeImpl;

  factory Dispute.fromJson(Map<String, dynamic> jsonSerialization) {
    return Dispute(
      ref: jsonSerialization['ref'] as int,
      task: jsonSerialization['task'] as int,
      reporter: jsonSerialization['reporter'] as int,
      reason: jsonSerialization['reason'] as String,
      resolution: jsonSerialization['resolution'] as String,
    );
  }

  int ref;

  int task;

  int reporter;

  String reason;

  String resolution;

  /// Returns a shallow copy of this [Dispute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Dispute copyWith({
    int? ref,
    int? task,
    int? reporter,
    String? reason,
    String? resolution,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Dispute',
      'ref': ref,
      'task': task,
      'reporter': reporter,
      'reason': reason,
      'resolution': resolution,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Dispute',
      'ref': ref,
      'task': task,
      'reporter': reporter,
      'reason': reason,
      'resolution': resolution,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DisputeImpl extends Dispute {
  _DisputeImpl({
    required int ref,
    required int task,
    required int reporter,
    required String reason,
    required String resolution,
  }) : super._(
         ref: ref,
         task: task,
         reporter: reporter,
         reason: reason,
         resolution: resolution,
       );

  /// Returns a shallow copy of this [Dispute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Dispute copyWith({
    int? ref,
    int? task,
    int? reporter,
    String? reason,
    String? resolution,
  }) {
    return Dispute(
      ref: ref ?? this.ref,
      task: task ?? this.task,
      reporter: reporter ?? this.reporter,
      reason: reason ?? this.reason,
      resolution: resolution ?? this.resolution,
    );
  }
}
