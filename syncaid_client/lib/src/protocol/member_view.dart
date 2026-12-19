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

abstract class MemberView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MemberView._({
    required this.ref,
    required this.nick,
    required this.role,
    required this.status,
    required this.zone,
    required this.capacity,
    required this.ready,
  });

  factory MemberView({
    required int ref,
    required String nick,
    required String role,
    required String status,
    required String zone,
    required int capacity,
    required bool ready,
  }) = _MemberViewImpl;

  factory MemberView.fromJson(Map<String, dynamic> jsonSerialization) {
    return MemberView(
      ref: jsonSerialization['ref'] as int,
      nick: jsonSerialization['nick'] as String,
      role: jsonSerialization['role'] as String,
      status: jsonSerialization['status'] as String,
      zone: jsonSerialization['zone'] as String,
      capacity: jsonSerialization['capacity'] as int,
      ready: _isc.BoolJsonExtension.fromJson(jsonSerialization['ready']),
    );
  }

  int ref;

  String nick;

  String role;

  String status;

  String zone;

  int capacity;

  bool ready;

  /// Returns a shallow copy of this [MemberView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MemberView copyWith({
    int? ref,
    String? nick,
    String? role,
    String? status,
    String? zone,
    int? capacity,
    bool? ready,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MemberView',
      'ref': ref,
      'nick': nick,
      'role': role,
      'status': status,
      'zone': zone,
      'capacity': capacity,
      'ready': ready,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MemberView',
      'ref': ref,
      'nick': nick,
      'role': role,
      'status': status,
      'zone': zone,
      'capacity': capacity,
      'ready': ready,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MemberViewImpl extends MemberView {
  _MemberViewImpl({
    required int ref,
    required String nick,
    required String role,
    required String status,
    required String zone,
    required int capacity,
    required bool ready,
  }) : super._(
         ref: ref,
         nick: nick,
         role: role,
         status: status,
         zone: zone,
         capacity: capacity,
         ready: ready,
       );

  /// Returns a shallow copy of this [MemberView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MemberView copyWith({
    int? ref,
    String? nick,
    String? role,
    String? status,
    String? zone,
    int? capacity,
    bool? ready,
  }) {
    return MemberView(
      ref: ref ?? this.ref,
      nick: nick ?? this.nick,
      role: role ?? this.role,
      status: status ?? this.status,
      zone: zone ?? this.zone,
      capacity: capacity ?? this.capacity,
      ready: ready ?? this.ready,
    );
  }
}
