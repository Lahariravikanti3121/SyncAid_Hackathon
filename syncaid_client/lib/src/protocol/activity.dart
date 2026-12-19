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

abstract class Activity
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Activity._({
    required this.revision,
    required this.at,
    required this.actor,
    required this.detail,
  });

  factory Activity({
    required int revision,
    required DateTime at,
    required String actor,
    required String detail,
  }) = _ActivityImpl;

  factory Activity.fromJson(Map<String, dynamic> jsonSerialization) {
    return Activity(
      revision: jsonSerialization['revision'] as int,
      at: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      actor: jsonSerialization['actor'] as String,
      detail: jsonSerialization['detail'] as String,
    );
  }

  int revision;

  DateTime at;

  String actor;

  String detail;

  /// Returns a shallow copy of this [Activity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Activity copyWith({
    int? revision,
    DateTime? at,
    String? actor,
    String? detail,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Activity',
      'revision': revision,
      'at': at.toJson(),
      'actor': actor,
      'detail': detail,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Activity',
      'revision': revision,
      'at': at.toJson(),
      'actor': actor,
      'detail': detail,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ActivityImpl extends Activity {
  _ActivityImpl({
    required int revision,
    required DateTime at,
    required String actor,
    required String detail,
  }) : super._(
         revision: revision,
         at: at,
         actor: actor,
         detail: detail,
       );

  /// Returns a shallow copy of this [Activity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Activity copyWith({
    int? revision,
    DateTime? at,
    String? actor,
    String? detail,
  }) {
    return Activity(
      revision: revision ?? this.revision,
      at: at ?? this.at,
      actor: actor ?? this.actor,
      detail: detail ?? this.detail,
    );
  }
}
